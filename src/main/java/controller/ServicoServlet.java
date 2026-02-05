package controller;

import dao.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Historico;
import model.Horario;
import model.Servico;

import java.io.IOException;
import java.sql.Time;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/servico")
public class ServicoServlet extends HttpServlet {

    private final ServicoDAO servicoDAO = new ServicoDAO();
    private final HistoricoDAO historicoDAO = new HistoricoDAO();
    private final HorarioDAO horarioDAO = new HorarioDAO();
    private final ClinicaDAO clinicaDAO = new ClinicaDAO();
    private final VeterinarioDAO veterinarioDAO = new VeterinarioDAO();
    private final AnimalDAO animalDAO = new AnimalDAO();

    private static boolean estaEntre(Timestamp dataHoraVerificar, Time inicio, Time fim) {
        LocalTime horaAlvo = dataHoraVerificar.toLocalDateTime().toLocalTime();
        LocalTime horaInicio = inicio.toLocalTime();
        LocalTime horaFim = fim.toLocalTime();

        if (horaInicio.isAfter(horaFim)) {
            return !horaAlvo.isBefore(horaInicio) || !horaAlvo.isAfter(horaFim);
        } else {
            return !horaAlvo.isBefore(horaInicio) && !horaAlvo.isAfter(horaFim);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("agendarForm".equals(action)) {
            request.setAttribute("listaClinicas", clinicaDAO.getAllLocalidades());
            request.setAttribute("listaVets", veterinarioDAO.getAllVeterinarios());
            request.setAttribute("listaAnimais", animalDAO.getAllAnimaisComTutor());
            String nifTutorParam = request.getParameter("nifTutor");
            if (nifTutorParam != null && !nifTutorParam.isEmpty()) {
                int tutor = Integer.parseInt(nifTutorParam);
                request.setAttribute("listaAnimaisTutor", animalDAO.getAnimalsByTutor(tutor));
            }
            request.getRequestDispatcher("agendar_servico.jsp").forward(request, response);
        } else if ("listVet".equals(action)) {
            int nLicenca = Integer.parseInt(request.getParameter("vet"));
            List<Servico> servicos = servicoDAO.getServicosPorVeterinario(nLicenca);
            request.setAttribute("servicos", servicos);
            request.getRequestDispatcher("lista_chamada.jsp").forward(request, response);

        } else if ("histAnimal".equals(action)) {
            int idAnimal = Integer.parseInt(request.getParameter("id"));
            List<Historico> historico = historicoDAO.getHistoricoByAnimal(idAnimal);
            request.setAttribute("historico", historico);
            request.getRequestDispatcher("historico_animal.jsp").forward(request, response);

        } else if ("reagendarList".equals(action)) {
            int nif = Integer.parseInt(request.getParameter("tutorNif"));
            List<Servico> servicosAgendados = servicoDAO.getServicosAgendadosPorTutor(nif);
            request.setAttribute("servicosAgendados", servicosAgendados);
            request.setAttribute("listaClinicas", clinicaDAO.getAllLocalidades());
            request.getRequestDispatcher("reagendar_lista.jsp").forward(request, response);

        } else if ("reagendarForm".equals(action)) {
            String dataHora = request.getParameter("dataHora");
            String localidade = request.getParameter("localidade");
            Timestamp timestamp = parseDateTime(dataHora);
            Servico servico = servicoDAO.getServico(timestamp, localidade);
            request.setAttribute("servico", servico);
            request.setAttribute("listaClinicas", clinicaDAO.getAllLocalidades());
            request.getRequestDispatcher("reagendar_servico.jsp").forward(request, response);

        } else if ("avaliarForm".equals(action)) {
            String idAnimal = request.getParameter("idAnimal");
            String dataHora = request.getParameter("dataHora");
            request.setAttribute("idAnimal", idAnimal);
            request.setAttribute("dataHora", dataHora);
            request.getRequestDispatcher("avaliar_servico.jsp").forward(request, response);

        }
    }

    // Agendar, cancelar, reagendar serviços
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("agendar".equals(action)) {
            Servico servico = new Servico();

            String dataHora = request.getParameter("dataHora");
            Timestamp timestamp = parseDateTime(dataHora);
            LocalDateTime localDateTime = timestamp.toLocalDateTime();
            java.sql.Date dataParaBD = java.sql.Date.valueOf(localDateTime.toLocalDate());
            String localidade = request.getParameter("localidade");

            Horario hClinica = horarioDAO.getHorarioByClinicaEData(localidade, dataParaBD);

            if (hClinica == null) {
                request.setAttribute("errorMessage", "A clínica está fechada ou não tem horário definido para este dia.");
                request.setAttribute("listaClinicas", clinicaDAO.getAllLocalidades());
                request.setAttribute("listaVets", veterinarioDAO.getAllVeterinarios());
                request.setAttribute("listaAnimais", animalDAO.getAllAnimaisComTutor());
                request.getRequestDispatcher("agendar_servico.jsp").forward(request, response);
                return;
            }

            if (estaEntre(timestamp, hClinica.getHoraInicio(), hClinica.getHoraFim())) {
                servico.setDataHora(timestamp);
                servico.setLocalidadeClinica(localidade);
                servico.setDescricao(request.getParameter("descricao"));
                servico.setCusto(Float.parseFloat(request.getParameter("custo")));
                servico.setVeterinarioEscalado(Integer.parseInt(request.getParameter("veterinario")));
                servico.setDiaServico(dataParaBD);
                servico.setIdAnimal(Integer.parseInt(request.getParameter("idAnimal")));
            } else {
                request.setAttribute("errorMessage", "A hora escolhida (" + timestamp.toLocalDateTime().toLocalTime() +
                        ") está fora do horário de expediente: " + hClinica.getHoraInicio() + " às " + hClinica.getHoraFim());
                request.setAttribute("listaClinicas", clinicaDAO.getAllLocalidades());
                request.setAttribute("listaVets", veterinarioDAO.getAllVeterinarios());
                request.setAttribute("listaAnimais", animalDAO.getAllAnimaisComTutor());
                request.getRequestDispatcher("agendar_servico.jsp").forward(request, response);
                return;
            }

            String tipoServico = request.getParameter("tipoServico");

            Map<String, Object> dadosEspecificos = new HashMap<>();

            switch (tipoServico) {
                case "consulta":
                    dadosEspecificos.put("motivo", request.getParameter("motivo"));
                    dadosEspecificos.put("diagnostico", request.getParameter("diagnostico"));

                    String sintomas = request.getParameter("sintomas");
                    if (sintomas != null && !sintomas.trim().isEmpty()) {
                        dadosEspecificos.put("sintomas", Arrays.asList(sintomas.split(",")));
                    }

                    String medicacao = request.getParameter("medicacao");
                    if (medicacao != null && !medicacao.trim().isEmpty()) {
                        dadosEspecificos.put("medicacao", Arrays.asList(medicacao.split(",")));
                    }
                    break;

                case "vacinacao":
                    dadosEspecificos.put("fabricante", request.getParameter("fabricante"));
                    dadosEspecificos.put("tipo", request.getParameter("tipo"));
                    break;

                case "cirurgia":
                    dadosEspecificos.put("tipo", request.getParameter("tipo"));
                    dadosEspecificos.put("notaPos", request.getParameter("notaPos"));
                    break;

                case "exame-fisico":
                    dadosEspecificos.put("temperatura", Float.parseFloat(request.getParameter("temperatura")));
                    dadosEspecificos.put("freqRespiratoria", Float.parseFloat(request.getParameter("freqRespiratoria")));
                    dadosEspecificos.put("freqCardiaca", Float.parseFloat(request.getParameter("freqCardiaca")));
                    dadosEspecificos.put("peso", Float.parseFloat(request.getParameter("peso")));
                    break;

                case "desparasitacao":
                    dadosEspecificos.put("tipo", request.getParameter("tipoDesparasitacao"));

                    String produtos = request.getParameter("produtos");
                    if (produtos != null && !produtos.trim().isEmpty()) {
                        dadosEspecificos.put("produtos", Arrays.asList(produtos.split(",")));
                    }
                    break;

                case "exame-complementar":
                    dadosEspecificos.put("tipo", request.getParameter("tipoExame"));

                    String resultado = request.getParameter("resultado");
                    if (resultado != null && !resultado.trim().isEmpty()) {
                        dadosEspecificos.put("resultado", resultado);
                    }
                    break;

                case "tratamento-terapeutico":
                    dadosEspecificos.put("descricao", request.getParameter("descricaoTratamento"));
                    break;

                default:
                    request.setAttribute("errorMessage", "Tipo de serviço inválido");
                    request.getRequestDispatcher("agendar_servico.jsp").forward(request, response);
                    return;
            }

            boolean success = servicoDAO.agendarServicoCompleto(servico, tipoServico, dadosEspecificos);

            if (success) {
                response.sendRedirect("servico?action=histAnimal&id=" + servico.getIdAnimal());
            } else {
                request.setAttribute("errorMessage", "Erro ao agendar serviço");
                request.getRequestDispatcher("agendar_servico.jsp").forward(request, response);
            }
        } else if ("servicoRealizado".equals(action)) {

            String dataHora = request.getParameter("dataHora");
            String localidade = request.getParameter("localidade");
            Timestamp timestamp = null;

            if (dataHora != null && !dataHora.trim().isEmpty()) {
                try {
                    timestamp = Timestamp.valueOf(dataHora);
                } catch (IllegalArgumentException e) {
                    System.out.println("Invalid timestamp format: " + dataHora);
                }
            }

            boolean success = servicoDAO.marcarComoRealizado(timestamp, localidade);

            if (success) {
                request.getRequestDispatcher("dashboard_vet.jsp").forward(request, response);
            } else {
                request.setAttribute("errorMessage", "Erro ao marcar realizado");
                request.getRequestDispatcher("lista_chamada.jsp").forward(request, response);
            }
        } else if ("cancelar".equals(action)) {

            Timestamp dataHora = parseDateTime(request.getParameter("dataHora"));
            String localidade = request.getParameter("localidade");
            int idAnimal = Integer.parseInt(request.getParameter("idAnimal"));

            boolean success = servicoDAO.cancelarServico(dataHora, localidade);

            if (success) {
                response.sendRedirect("servico?action=histAnimal&id=" + idAnimal);
            } else {
                request.setAttribute("errorMessage", "Erro ao cancelar serviço");
                request.getRequestDispatcher("cancelar_servico.jsp").forward(request, response);
            }
        } else if ("reagendar".equals(action)) {
            Timestamp dataHoraAntiga = parseDateTime(request.getParameter("dataHoraAntiga"));
            String localidadeAntiga = request.getParameter("localidadeAntiga");
            Timestamp dataHoraNova = parseDateTime(request.getParameter("dataHoraNova"));
            String localidadeNova = request.getParameter("localidadeNova");
            int idAnimal = Integer.parseInt(request.getParameter("idAnimal"));

            java.sql.Date dataParaBDNova = new java.sql.Date(dataHoraNova.getTime());
            Horario hClinica = horarioDAO.getHorarioByClinicaEData(localidadeNova, dataParaBDNova);

            if (hClinica == null) {
                request.setAttribute("errorMessage", "A clínica está fechada ou não tem horário definido para este dia.");
                Servico servico = servicoDAO.getServico(dataHoraAntiga, localidadeAntiga);
                request.setAttribute("servico", servico);
                request.setAttribute("listaClinicas", clinicaDAO.getAllLocalidades());
                request.getRequestDispatcher("reagendar_servico.jsp").forward(request, response);
                return;
            }

            if (!estaEntre(dataHoraNova, hClinica.getHoraInicio(), hClinica.getHoraFim())) {
                request.setAttribute("errorMessage", "A hora escolhida está fora do horário de expediente: " + hClinica.getHoraInicio() + " às " + hClinica.getHoraFim());
                Servico servico = servicoDAO.getServico(dataHoraAntiga, localidadeAntiga);
                request.setAttribute("servico", servico);
                request.setAttribute("listaClinicas", clinicaDAO.getAllLocalidades());
                request.getRequestDispatcher("reagendar_servico.jsp").forward(request, response);
                return;
            }

            boolean success = servicoDAO.reagendarServico(
                    dataHoraAntiga, localidadeAntiga,
                    dataHoraNova, localidadeNova
            );

            if (success) {
                response.sendRedirect("servico?action=histAnimal&id=" + idAnimal);
            } else {
                request.setAttribute("errorMessage", "Erro ao reagendar serviço");
                Servico servico = servicoDAO.getServico(dataHoraAntiga, localidadeAntiga);
                request.setAttribute("servico", servico);
                request.setAttribute("listaClinicas", clinicaDAO.getAllLocalidades());
                request.getRequestDispatcher("reagendar_servico.jsp").forward(request, response);
            }
        } else if ("rejeitar".equals(action)) {
            Timestamp dataHora = parseDateTime(request.getParameter("dataHora"));
            String localidade = request.getParameter("localidade");

            boolean success = servicoDAO.rejeitarServico(dataHora, localidade);

            if (success) {
                response.sendRedirect("servico?action=reagendarList");
            } else {
                request.setAttribute("errorMessage", "Erro ao rejeitar serviço");
                response.sendRedirect("servico?action=reagendarList");
            }
        } else if ("avaliar".equals(action)) {
            int idAnimal = Integer.parseInt(request.getParameter("idAnimal"));
            Timestamp dataHora = parseDateTime(request.getParameter("dataHora"));
            String comentario = request.getParameter("comentario");

            boolean success = servicoDAO.submeterAvaliacao(idAnimal, dataHora, comentario);

            if (success) {
                response.sendRedirect("servico?action=histAnimal&id=" + idAnimal);
            } else {
                request.setAttribute("errorMessage", "Erro ao gravar a avaliação.");
                request.setAttribute("idAnimal", String.valueOf(idAnimal));
                request.setAttribute("dataHora", request.getParameter("dataHora"));
                request.getRequestDispatcher("avaliar_servico.jsp").forward(request, response);
            }
        } else if ("registrarConsulta".equals(action)) {
            Timestamp dataHora = parseDateTime(request.getParameter("dataHora"));
            String localidade = request.getParameter("localidade");
            int idAnimal = Integer.parseInt(request.getParameter("idAnimal"));

            // Dados da consulta
            String motivo = request.getParameter("motivo");
            String diagnostico = request.getParameter("diagnostico");
            String sintomas = request.getParameter("sintomas");
            String medicacao = request.getParameter("medicacao");
            String notas = request.getParameter("notas");

            // Exame físico
            String tempStr = request.getParameter("temperatura");
            String pesoStr = request.getParameter("peso");
            String fcStr = request.getParameter("freqCardiaca");
            String frStr = request.getParameter("freqRespiratoria");

            Float temperatura = (tempStr != null && !tempStr.isEmpty()) ? Float.parseFloat(tempStr) : null;
            Float peso = (pesoStr != null && !pesoStr.isEmpty()) ? Float.parseFloat(pesoStr) : null;
            Float freqCardiaca = (fcStr != null && !fcStr.isEmpty()) ? Float.parseFloat(fcStr) : null;
            Float freqRespiratoria = (frStr != null && !frStr.isEmpty()) ? Float.parseFloat(frStr) : null;

            // Atualizar consulta na base de dados
            boolean success = servicoDAO.registrarConsulta(
                    dataHora, localidade, motivo, diagnostico, sintomas, medicacao,
                    temperatura, peso, freqCardiaca, freqRespiratoria
            );

            if (success) {
                servicoDAO.marcarComoRealizado(dataHora, localidade);
                response.sendRedirect("servico?action=histAnimal&id=" + idAnimal);
            } else {
                request.setAttribute("errorMessage", "Erro ao registar consulta");
                request.getRequestDispatcher("registar_consulta.jsp").forward(request, response);
            }


        }
    }

    private Timestamp parseDateTime(String dateTimeLocal) {
        if (dateTimeLocal == null || dateTimeLocal.isEmpty()) {
            return null;
        }

        // datetime-local vem como "2025-12-22T14:30"
        String formatted = dateTimeLocal.replace("T", " ");

        // Se não tem segundos, adiciona ":00"
        if (formatted.length() == 16) {
            formatted += ":00";
        }

        return Timestamp.valueOf(formatted);
    }


}
