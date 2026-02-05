package controller;

import dao.VeterinarioDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Veterinario;

import java.io.IOException;
import java.util.List;

@WebServlet("/veterinario")
public class VeterinarioServlet extends HttpServlet {

    private final VeterinarioDAO veterinarioDAO = new VeterinarioDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("view".equals(action)) {
            int nlicenca = Integer.parseInt(request.getParameter("licenca"));
            Veterinario vet = veterinarioDAO.getVeterinarioByLicenca(nlicenca);
            request.setAttribute("veterinario", vet);
            request.getRequestDispatcher("veterinario_detalhes.jsp").forward(request, response);

        } else if ("list".equals(action)) {
            List<Veterinario> veterinarios = veterinarioDAO.getAllVeterinarios();
            request.setAttribute("veterinarios", veterinarios);
            request.getRequestDispatcher("lista_veterinarios.jsp").forward(request, response);

        } else {
            response.sendRedirect("gestao_veterinarios.jsp");
        }
    }

    // Criar ou atualizar veterinário
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("create".equals(action)) {
            Veterinario vet = new Veterinario();
            vet.setNlicenca(Integer.parseInt(request.getParameter("nlicenca")));
            vet.setNome(request.getParameter("nome"));

            boolean success = veterinarioDAO.insertVeterinario(vet);
            if (success) {
                response.sendRedirect("veterinario?action=view&licenca=" + vet.getNlicenca());
            } else {
                request.setAttribute("errorMessage", "Erro ao criar veterinário");
                request.getRequestDispatcher("criar_veterinario.jsp").forward(request, response);
            }

        } else if ("update".equals(action)) {
            Veterinario vet = new Veterinario();
            vet.setNlicenca(Integer.parseInt(request.getParameter("nlicenca")));
            vet.setNome(request.getParameter("nome"));

            boolean success = veterinarioDAO.updateVeterinario(vet);
            if (success) {
                response.sendRedirect("veterinario?action=view&licenca=" + vet.getNlicenca());
            } else {
                request.setAttribute("errorMessage", "Erro ao atualizar veterinário");
                request.getRequestDispatcher("editar_veterinario.jsp").forward(request, response);
            }
        }
    }
}
