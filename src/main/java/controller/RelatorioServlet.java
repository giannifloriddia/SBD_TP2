package controller;

import dao.RelatorioDAO;
import dao.ServicoDAO;
import dao.TutorDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.AnimalNode;

import java.io.IOException;
import java.util.List;

@WebServlet("/relatorio")
public class RelatorioServlet extends HttpServlet {

    private final RelatorioDAO relatorioDAO = new RelatorioDAO();
    private final TutorDAO tutorDAO = new TutorDAO();
    private final ServicoDAO servicoDAO = new ServicoDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("idadeAnimal".equals(action)) {
            int idAnimal = Integer.parseInt(request.getParameter("id"));
            String idade = relatorioDAO.getIdadeAnimal(idAnimal);
            request.setAttribute("idadeInfo", idade);
            request.getRequestDispatcher("idade_animal.jsp").forward(request, response);

        } else if ("arvoreGenealogica".equals(action)) {
            int idAnimal = Integer.parseInt(request.getParameter("id"));
            AnimalNode arvore = relatorioDAO.getArvoreGenealogica(idAnimal);

            if (arvore != null) {
                String htmlTree = arvore.toHtmlTree();
                request.setAttribute("arvoreHtml", htmlTree);
                request.setAttribute("animalNome", arvore.getNome());
            } else {
                request.setAttribute("erro", "Animal não encontrado");
            }
            request.getRequestDispatcher("arvore_genealogica.jsp").forward(request, response);
        } else if ("animaisExpectativa".equals(action)) {
            List<String> animais = relatorioDAO.getAnimaisUltrapassaramExpectativa();
            request.setAttribute("animais", animais);
            request.getRequestDispatcher("relatorio_expectativa.jsp").forward(request, response);

        } else if ("tutoresExcessoPeso".equals(action)) {
            List<String> tutores = tutorDAO.getTutoresComAnimaisExcessoPeso();
            request.setAttribute("tutores", tutores);
            request.getRequestDispatcher("relatorio_excesso_peso.jsp").forward(request, response);

        } else if ("tutoresCancelamentos".equals(action)) {
            List<String> tutores = tutorDAO.getTutoresComMaisCancelamentos();
            request.setAttribute("tutores", tutores);
            request.getRequestDispatcher("relatorio_cancelamentos.jsp").forward(request, response);

        } else if ("agendamentosProxSemana".equals(action)) {
            List<String> agendamentos = servicoDAO.getAgendamentosProximaSemana();
            request.setAttribute("agendamentos", agendamentos);
            request.getRequestDispatcher("relatorio_prox_semana.jsp").forward(request, response);

        } else if ("historicoExport".equals(action)) {
            int idAnimal = Integer.parseInt(request.getParameter("id"));
            List<String> historico = relatorioDAO.getHistoricoClinicoCompleto(idAnimal);
            request.setAttribute("historico", historico);
            request.setAttribute("idAnimal", idAnimal);
            request.getRequestDispatcher("exportar_historico.jsp").forward(request, response);

        } else {
            response.sendRedirect("dashboard_relatorios.jsp");
        }
    }
}
