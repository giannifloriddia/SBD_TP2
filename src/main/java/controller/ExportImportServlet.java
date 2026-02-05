package controller;

import dao.AnimalDAO;
import dao.ServicoDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import model.Animal;
import model.Servico;
import util.*;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/exportimport")
@MultipartConfig
public class ExportImportServlet extends HttpServlet {

    private final ServicoDAO servicoDAO = new ServicoDAO();
    private final AnimalDAO animalDAO = new AnimalDAO();

    // Exportar histórico
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        if ("export".equals(action)) {
            int idAnimal = Integer.parseInt(request.getParameter("id"));
            String formato = request.getParameter("formato");

            Animal animal = animalDAO.getAnimalById(idAnimal);
            List<Servico> servicos = servicoDAO.getServicosPorAnimal(idAnimal);

            if (animal == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Animal não encontrado");
                return;
            }

            try {
                String content = "";
                String fileName = "registo_clinico_" + idAnimal;

                if ("xml".equalsIgnoreCase(formato)) {
                    content = XMLExporter.exportCompletoToXML(animal, servicos);
                    response.setContentType("application/xml");
                    fileName += ".xml";
                } else {
                    content = JSONExporter.exportCompletoToJSON(animal, servicos);
                    response.setContentType("application/json");
                    fileName += ".json";
                }

                response.setHeader("Content-Disposition", "attachment; filename=" + fileName);
                response.getWriter().print(content);
            } catch (Exception e) {
                e.printStackTrace();
                response.sendError(500, "Erro na exportação.");
            }
        }
    }

    // Importar histórico
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("import".equals(action)) {
            Part filePart = request.getPart("file");
            String fileName = filePart.getSubmittedFileName();

            // Ler conteúdo do ficheiro
            BufferedReader reader = new BufferedReader(
                    new InputStreamReader(filePart.getInputStream(), StandardCharsets.UTF_8)
            );
            String content = reader.lines().collect(Collectors.joining("\n"));
            reader.close();

            try {
                ImportReport report = null;

                if (fileName.endsWith(".xml")) {
                    // IMPORTAR XML
                    XMLImporter.ImportResult result = XMLImporter.importFromXML(content);
                    report = processImport(result.animal, result.servicos);

                } else if (fileName.endsWith(".json")) {
                    // IMPORTAR JSON
                    JSONImporter.ImportResult result = JSONImporter.importFromJSON(content);
                    report = processImport(result.animal, result.servicos);

                } else {
                    request.setAttribute("errorMessage", "❌ Formato de ficheiro inválido. Use XML ou JSON.");
                    request.getRequestDispatcher("importar_historico.jsp").forward(request, response);
                    return;
                }

                // Passar o relatório para a JSP de resultado
                request.setAttribute("importReport", report);
                request.getRequestDispatcher("importar_resultado.jsp").forward(request, response);

            } catch (Exception e) {
                e.printStackTrace();
                request.setAttribute("errorMessage",
                        "❌ Erro crítico ao importar: " + e.getMessage());
                request.getRequestDispatcher("importar_historico.jsp").forward(request, response);
            }
        }
    }


    private ImportReport processImport(Animal animalNovo, List<Servico> servicos) {
        ImportReport report = new ImportReport();

        try {
            Animal animalExistente = animalDAO.getAnimalById(animalNovo.getIdAnimal());

            if (animalExistente == null) {
                report.setAnimalId(animalNovo.getIdAnimal());
                report.setAnimalNome(animalNovo.getNome());
                System.err.println("❌ Animal ID " + animalNovo.getIdAnimal() + " não encontrado.");
                return report;
            }

            report.setAnimalId(animalExistente.getIdAnimal());
            report.setAnimalNome(animalExistente.getNome());

            boolean houveAlteracoes = false;

            // Comparar cada campo
            if (!animalExistente.getNome().equals(animalNovo.getNome())) {
                report.addCampoAlterado("Nome", animalExistente.getNome(), animalNovo.getNome());
                houveAlteracoes = true;
            }

            if (!animalExistente.getEspecie().equals(animalNovo.getEspecie())) {
                report.addCampoAlterado("Espécie", animalExistente.getEspecie(), animalNovo.getEspecie());
                houveAlteracoes = true;
            }

            if (!animalExistente.getRaca().equals(animalNovo.getRaca())) {
                report.addCampoAlterado("Raça", animalExistente.getRaca(), animalNovo.getRaca());
                houveAlteracoes = true;
            }

            if (!animalExistente.getSexo().equals(animalNovo.getSexo())) {
                report.addCampoAlterado("Sexo", animalExistente.getSexo(), animalNovo.getSexo());
                houveAlteracoes = true;
            }

            if (!animalExistente.getEstadoReprodutivo().equals(animalNovo.getEstadoReprodutivo())) {
                report.addCampoAlterado("Estado Reprodutivo", animalExistente.getEstadoReprodutivo(), animalNovo.getEstadoReprodutivo());
                houveAlteracoes = true;
            }

            if (animalExistente.getPeso() != animalNovo.getPeso()) {
                report.addCampoAlterado("Peso", String.valueOf(animalExistente.getPeso()), String.valueOf(animalNovo.getPeso()));
                houveAlteracoes = true;
            }

            // Se houve alterações, atualizar
            if (houveAlteracoes) {
                animalDAO.updateAnimal(animalNovo);
                report.setAnimalAtualizado(true);
                System.out.println("✅ Animal ID " + animalNovo.getIdAnimal() + " atualizado com " +
                        report.getCamposAlterados().size() + " alterações.");
            } else {
                report.setAnimalAtualizado(false);
                System.out.println("ℹ️ Animal ID " + animalNovo.getIdAnimal() + " sem alterações.");
            }

            for (Servico servico : servicos) {
                String dataHoraStr = servico.getDataHora() != null ? servico.getDataHora().toString() : "N/A";
                String descricao = servico.getDescricao();

                try {
                    // Verificar duplicado
                    Servico existing = servicoDAO.getServicoPorDataHora(
                            servico.getIdAnimal(),
                            servico.getDataHora()
                    );

                    if (existing != null) {
                        report.addServicoStatus(
                                dataHoraStr,
                                descricao,
                                "DUPLICATE",
                                "Serviço já existe com esta data/hora",
                                "Altere a dataHora para importar como novo serviço"
                        );
                        System.out.println("⏭️ Duplicado: " + dataHoraStr);

                    } else {
                        // Tentar inserir
                        boolean inserted = servicoDAO.insertServico(servico);

                        if (inserted) {
                            report.addServicoStatus(
                                    dataHoraStr,
                                    descricao,
                                    "SUCCESS",
                                    "Serviço importado com sucesso",
                                    null
                            );
                            System.out.println("✅ Importado: " + dataHoraStr);
                        } else {
                            report.addServicoStatus(
                                    dataHoraStr,
                                    descricao,
                                    "FAILED",
                                    "Erro desconhecido ao inserir serviço",
                                    "Verifique os logs do servidor"
                            );
                            System.err.println("❌ Falhou: " + dataHoraStr);
                        }
                    }

                } catch (Exception e) {
                    String motivo;
                    String solucao;

                    // Analisar tipo de erro
                    String errorMsg = e.getMessage();

                    if (errorMsg.contains("fk_servico_horario")) {
                        motivo = "Data/Localidade inválida: não existe horário disponível";
                        solucao = "Verifique se existe horário para " + servico.getDiaServico() +
                                " em " + servico.getLocalidadeClinica();

                    } else if (errorMsg.contains("fk_servico_veterinario")) {
                        motivo = "Veterinário inválido: licença " + servico.getVeterinarioEscalado() + " não existe";
                        solucao = "Use um número de licença válido de veterinário existente";

                    } else if (errorMsg.contains("Data truncation")) {
                        motivo = "Dados muito longos para um ou mais campos";
                        solucao = "Reduza o tamanho dos campos (ex: transponder, descrição)";

                    } else {
                        motivo = "Erro: " + errorMsg;
                        solucao = "Contacte o administrador do sistema";
                    }

                    report.addServicoStatus(
                            dataHoraStr,
                            descricao,
                            "FAILED",
                            motivo,
                            solucao
                    );

                    System.err.println("❌ Erro ao importar serviço " + dataHoraStr + ": " + motivo);
                    e.printStackTrace();
                }
            }

            // RESUMO FINAL
            System.out.println("\n═══════════════════════════════════════════════════════════");
            System.out.println("✅ IMPORTAÇÃO CONCLUÍDA:");
            System.out.println("   - Animal: " + report.getAnimalNome() + " (ID " + report.getAnimalId() + ")");
            System.out.println("   - Campos alterados: " + report.getCamposAlterados().size());
            System.out.println("   - Serviços novos: " + report.getServicosNovos());
            System.out.println("   - Duplicados ignorados: " + report.getServicosDuplicados());
            System.out.println("   - Serviços falhados: " + report.getServicosFalhou());
            System.out.println("═══════════════════════════════════════════════════════════\n");

            return report;

        } catch (Exception e) {
            e.printStackTrace();
            return report;
        }
    }
}
