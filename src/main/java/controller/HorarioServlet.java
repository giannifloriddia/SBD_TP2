package controller;

import dao.HorarioDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Horario;

import java.io.IOException;
import java.sql.Date;
import java.sql.Time;
import java.util.List;

@WebServlet("/horario")
public class HorarioServlet extends HttpServlet {

    private final HorarioDAO horarioDAO = new HorarioDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("createForm".equals(action)) {
            List<String> clinicas = horarioDAO.getAllClinicas();
            request.setAttribute("listaClinicas", clinicas);
            request.getRequestDispatcher("criar_horario.jsp").forward(request, response);

        } else if ("list".equals(action)) {
            try {
                List<Horario> horarios = horarioDAO.getAllHorarios();
                request.setAttribute("horarios", horarios);
                request.getRequestDispatcher("lista_horarios.jsp").forward(request, response);
            } catch (Exception e) {
                request.setAttribute("errorMessage", "Erro ao carregar horários.");
                request.getRequestDispatcher("lista_horarios.jsp").forward(request, response);
            }
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("create".equals(action)) {
            try {
                String localidade = request.getParameter("localidade");
                Date data = Date.valueOf(request.getParameter("dataVigor"));
                Time inicio = Time.valueOf(request.getParameter("horaInicio") + ":00");
                Time fim = Time.valueOf(request.getParameter("horaFim") + ":00");

                Horario h = new Horario(localidade, data, inicio, fim);

                if (horarioDAO.createHorario(h)) {
                    response.sendRedirect("dashboard_admin.jsp?msg=sucesso");
                } else {
                    // Se falhar (ex: fim-de-semana), recarrega o formulário com erro
                    request.setAttribute("errorMessage", "Erro: Data proibida (FDS) ou sobreposição.");
                    request.setAttribute("listaClinicas", horarioDAO.getAllClinicas());
                    request.getRequestDispatcher("criar_horario.jsp").forward(request, response);
                }
            } catch (Exception e) {
                response.sendRedirect("horario?action=createForm&error=dados_invalidos");
            }
        }
    }
}