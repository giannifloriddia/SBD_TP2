package controller;

import dao.AnimalDAO;
import dao.HistoricoDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Animal;
import model.Historico;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/historico")
public class HistoricoServlet extends HttpServlet {

    private final HistoricoDAO historicoDAO = new HistoricoDAO();
    private final AnimalDAO animalDAO = new AnimalDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int nif = Integer.parseInt(request.getParameter("tutorNif"));

        List<Historico> historicos = new ArrayList<>();

        List<Animal> animals = animalDAO.getAnimalsByTutor(nif);

        if (animals != null && !animals.isEmpty()) {
            for (Animal animal : animals) {
                List<Historico> historicos_animal = historicoDAO.getHistoricoByAnimal(animal.getIdAnimal());

                if (historicos_animal != null && !historicos_animal.isEmpty()) {
                    // addAll em vez de add - junta tudo numa lista única
                    historicos.addAll(historicos_animal);
                }
            }
        }

        // Enviar lista única para o JSP
        request.setAttribute("historicos", historicos);
        request.getRequestDispatcher("historico_cliente.jsp").forward(request, response);
    }
}
