package controller;

import dao.TutorDAO;
import dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Tutor;
import model.User;

import java.io.IOException;

@WebServlet("/utilizador")
public class UtilizadorServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();
    private final TutorDAO tutorDAO = new TutorDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int nif = Integer.parseInt(request.getParameter("nif"));
        Tutor tutor = tutorDAO.getTutorByNif(nif);

        if (tutor != null && tutorDAO.getIdUtilizadorByNif(nif) == 0) {

            String username = request.getParameter("username");

            User user = new User(0, username, "Cliente");
            boolean success = userDAO.saveUser(user, request.getParameter("password"));

            if (success) {
                int id = userDAO.getUserIdByUsername(username);
                tutorDAO.updateId(tutor, id);
                response.sendRedirect("tutor?action=view&nif=" + nif);
            } else {
                request.setAttribute("errorMessage", "Erro ao criar utilizador");
                request.getRequestDispatcher("criar_utilizador.jsp").forward(request, response);
            }

        } else {
            request.setAttribute("errorMessage", "Tutor não encontrado ou já com utilizador associado");
            request.getRequestDispatcher("criar_utilizador.jsp").forward(request, response);
        }

    }

}
