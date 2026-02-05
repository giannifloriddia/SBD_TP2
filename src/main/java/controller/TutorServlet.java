package controller;

import dao.TutorDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Tutor;

import java.io.IOException;
import java.util.List;

@WebServlet("/tutor")
public class TutorServlet extends HttpServlet {

    private final TutorDAO tutorDAO = new TutorDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("view".equals(action)) {
            int nif = Integer.parseInt(request.getParameter("nif"));
            Tutor tutor = tutorDAO.getTutorByNif(nif);
            request.setAttribute("tutor", tutor);
            request.getRequestDispatcher("tutor_detalhes.jsp").forward(request, response);

        } else if ("list".equals(action)) {
            List<Tutor> tutores = tutorDAO.getAllTutores();
            request.setAttribute("tutores", tutores);
            request.getRequestDispatcher("lista_tutores.jsp").forward(request, response);

        } else if ("createForm".equals(action)) {
            request.getRequestDispatcher("criar_tutor.jsp").forward(request, response);

        } else {
            response.sendRedirect("tutor?action=list");
        }
    }

    // Criar ou atualizar tutor
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("create".equals(action)) {
            Tutor tutor = new Tutor();
            tutor.setNif(request.getParameter("nif"));
            tutor.setNomeCompleto(request.getParameter("nomeCompleto"));
            tutor.setPrefLinguCult(request.getParameter("prefLinguCult"));
            tutor.setDistrito(request.getParameter("distrito"));
            tutor.setFreguesia(request.getParameter("freguesia"));
            tutor.setConcelho(request.getParameter("concelho"));
            tutor.setMoradaCompleta(request.getParameter("moradaCompleta"));
            tutor.setEmpresa(request.getParameter("empresa") != null);
            String capitalStr = request.getParameter("capitalSocial");
            tutor.setCapitalSocial(capitalStr != null && !capitalStr.trim().isEmpty() ? Double.valueOf(capitalStr) : null);

            try {
                if (tutorDAO.getTutorByNif(Integer.parseInt(tutor.getNif())) != null) {
                    request.setAttribute("errorMessage", "Já existe um tutor com este NIF.");
                    request.setAttribute("tutor", tutor);
                    request.getRequestDispatcher("criar_tutor.jsp").forward(request, response);
                    return;
                }
            } catch (NumberFormatException e) {
                request.setAttribute("errorMessage", "NIF inválido.");
                request.getRequestDispatcher("criar_tutor.jsp").forward(request, response);
                return;
            }

            boolean success = tutorDAO.insertTutor(tutor);
            if (success) {
                response.sendRedirect("tutor?action=view&nif=" + tutor.getNif());
            } else {
                request.setAttribute("errorMessage", "Erro ao criar tutor");
                request.getRequestDispatcher("criar_tutor.jsp").forward(request, response);
            }

        } else if ("update".equals(action)) {
            Tutor tutor = new Tutor();
            tutor.setNif(request.getParameter("nif"));
            tutor.setNomeCompleto(request.getParameter("nomeCompleto"));
            tutor.setPrefLinguCult(request.getParameter("prefLinguCult"));
            tutor.setDistrito(request.getParameter("distrito"));
            tutor.setFreguesia(request.getParameter("freguesia"));
            tutor.setConcelho(request.getParameter("concelho"));
            tutor.setMoradaCompleta(request.getParameter("moradaCompleta"));
            tutor.setEmpresa(request.getParameter("empresa") != null);
            String capitalStr = request.getParameter("capitalSocial");
            tutor.setCapitalSocial(capitalStr != null && !capitalStr.trim().isEmpty() ? Double.valueOf(capitalStr) : null);

            boolean success = tutorDAO.updateTutor(tutor);
            if (success) {
                response.sendRedirect("tutor?action=view&nif=" + tutor.getNif());
            } else {
                request.setAttribute("errorMessage", "Erro ao atualizar tutor");
                request.getRequestDispatcher("editar_tutor.jsp").forward(request, response);
            }
        }
    }
}
