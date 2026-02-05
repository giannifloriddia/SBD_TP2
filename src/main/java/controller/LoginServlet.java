package controller;

import dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;

import java.io.IOException;

@WebServlet("/auth")
public class LoginServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String u = request.getParameter("username");
        String p = request.getParameter("password");

        User user = userDAO.authenticate(u, p);

        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("loggedUser", user);

            // Redirecionar consoante o perfil
            switch (user.getTipoUser()) {
                case "Veterinario":
                    response.sendRedirect("dashboard_vet.jsp");
                    break;
                case "Rececionista":
                    response.sendRedirect("dashboard_rececao.jsp");
                    break;
                case "Gerente":
                    response.sendRedirect("dashboard_admin.jsp");
                    break;
                default:
                    response.sendRedirect("dashboard_cliente.jsp");
            }
        } else {
            request.setAttribute("errorMessage", "Credenciais inválidas!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}