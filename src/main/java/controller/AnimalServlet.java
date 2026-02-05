package controller;

import dao.AnimalDAO;
import dao.TutorDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import model.Animal;
import model.Tutor;

import java.io.File;
import java.io.IOException;
import java.sql.Date;
import java.util.List;

@WebServlet("/animal")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 2,  // 2MB - threshold antes de escrever em disco
        maxFileSize = 1024 * 1024 * 10,       // 10MB - tamanho máximo do ficheiro
        maxRequestSize = 1024 * 1024 * 50     // 50MB - tamanho máximo do request completo
)
public class AnimalServlet extends HttpServlet {

    private final AnimalDAO animalDAO = new AnimalDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("createForm".equals(action)) {
            List<String[]> racas = animalDAO.getAllRacas();
            request.setAttribute("listaRacas", racas);

            TutorDAO tutorDAO = new TutorDAO();
            List<Tutor> tutores = tutorDAO.getAllTutores();
            request.setAttribute("listaTutores", tutores);

            request.getRequestDispatcher("criar_animal.jsp").forward(request, response);

        } else if ("list".equals(action)) {
            List<Animal> animais = animalDAO.getAllAnimais();
            request.setAttribute("animais", animais);
            request.getRequestDispatcher("lista_animais_admin.jsp").forward(request, response);

        } else if ("view".equals(action)) {
            int idAnimal = Integer.parseInt(request.getParameter("id"));
            Animal animal = animalDAO.getAnimalById(idAnimal);
            request.setAttribute("animal", animal);
            request.getRequestDispatcher("animal_detalhes.jsp").forward(request, response);

        } else if ("byTutor".equals(action)) {
            int nifCliente = Integer.parseInt(request.getParameter("nif"));
            List<Animal> animais = animalDAO.getAnimalsByTutor(nifCliente);
            request.setAttribute("animais", animais);
            request.getRequestDispatcher("lista_animais.jsp").forward(request, response);

        } else if ("autocomplete".equals(action)) {
            String nomeTutor = request.getParameter("nome");
            List<Animal> animais = animalDAO.getAnimalsByTutorName(nomeTutor);

            // Retornar JSON para o autocomplete
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");

            StringBuilder json = new StringBuilder("[");
            for (int i = 0; i < animais.size(); i++) {
                Animal a = animais.get(i);
                if (i > 0) json.append(",");
                json.append("{");
                json.append("\"idAnimal\":").append(a.getIdAnimal()).append(",");
                json.append("\"nome\":\"").append(escapeJson(a.getNome())).append("\",");
                json.append("\"raca\":\"").append(escapeJson(a.getRaca())).append("\",");
                json.append("\"especie\":\"").append(escapeJson(a.getEspecie())).append("\",");
                json.append("\"nomeTutor\":\"").append(escapeJson(a.getNomeTutor())).append("\"");
                json.append("}");
            }
            json.append("]");

            response.getWriter().write(json.toString());

        } else {
            response.sendRedirect("gestao_animais.jsp");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("create".equals(action)) {
            Animal animal = new Animal();
            animal.setnTransponder(request.getParameter("transponder"));
            animal.setNome(request.getParameter("nome"));
            animal.setEstadoReprodutivo(request.getParameter("estadoReprodutivo"));
            animal.setDataNascimento(Date.valueOf(request.getParameter("dataNascimento")));
            animal.setSexo(request.getParameter("sexo"));
            animal.setPeso(Float.parseFloat(request.getParameter("peso")));

            // Raça e espécie (formato: "Labrador|Canis lupus familiaris")
            String racaEspecie = request.getParameter("racaEspecie");
            if (racaEspecie != null && racaEspecie.contains("|")) {
                String[] partes = racaEspecie.split("\\|");
                animal.setRaca(partes[0]);
                animal.setEspecie(partes[1]);
            }

            animal.setNifCliente(request.getParameter("nifCliente"));

            // UPLOAD DE FOTOGRAFIA
            String caminhoFoto = null;
            try {
                Part filePart = request.getPart("fotografia"); // Nome do campo no formulário

                if (filePart != null && filePart.getSize() > 0) {
                    String fileName = extractFileName(filePart);

                    // Gerar nome único para evitar conflitos
                    String uniqueFileName = System.currentTimeMillis() + "_" + fileName;

                    // Caminho onde guardar (dentro de webapp/uploads)
                    String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
                    File uploadDir = new File(uploadPath);
                    if (!uploadDir.exists()) {
                        uploadDir.mkdir(); // Cria a pasta se não existir
                    }

                    // Guardar ficheiro no disco
                    String filePath = uploadPath + File.separator + uniqueFileName;
                    filePart.write(filePath);

                    // Caminho relativo para guardar na BD
                    caminhoFoto = "uploads/" + uniqueFileName;

                    System.out.println("✅ Foto guardada: " + caminhoFoto);
                }
            } catch (Exception e) {
                System.err.println("❌ Erro ao fazer upload da foto: " + e.getMessage());
                e.printStackTrace();
            }

            animal.setFotografia(caminhoFoto);

            // Inserir na base de dados
            boolean success = animalDAO.insertAnimal(animal);
            if (success) {
                response.sendRedirect("animal?action=byTutor&nif=" + animal.getNifCliente());
            } else {
                request.setAttribute("errorMessage", "Erro ao criar animal");
                request.setAttribute("listaRacas", animalDAO.getAllRacas());
                request.getRequestDispatcher("criar_animal.jsp").forward(request, response);
            }

        } else if ("update".equals(action)) {
            Animal animal = new Animal();
            animal.setIdAnimal(Integer.parseInt(request.getParameter("idAnimal")));
            animal.setnTransponder(request.getParameter("transponder"));
            animal.setNome(request.getParameter("nome"));
            animal.setEstadoReprodutivo(request.getParameter("estadoReprodutivo"));
            animal.setDataNascimento(Date.valueOf(request.getParameter("dataNascimento")));
            animal.setSexo(request.getParameter("sexo"));
            animal.setPeso(Float.parseFloat(request.getParameter("peso")));
            animal.setRaca(request.getParameter("raca"));
            animal.setEspecie(request.getParameter("especie"));
            animal.setNifCliente(request.getParameter("nifCliente"));

            String caminhoFoto = request.getParameter("fotografiaExistente"); // Mantém a foto antiga por defeito

            try {
                Part filePart = request.getPart("fotografia");

                if (filePart != null && filePart.getSize() > 0) {
                    // Nova foto foi enviada - substituir
                    String fileName = extractFileName(filePart);
                    String uniqueFileName = System.currentTimeMillis() + "_" + fileName;

                    String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
                    File uploadDir = new File(uploadPath);
                    if (!uploadDir.exists()) {
                        uploadDir.mkdir();
                    }

                    String filePath = uploadPath + File.separator + uniqueFileName;
                    filePart.write(filePath);

                    caminhoFoto = "uploads/" + uniqueFileName;

                    System.out.println("✅ Nova foto guardada: " + caminhoFoto);

                }
            } catch (Exception e) {
                System.err.println("❌ Erro ao fazer upload da nova foto: " + e.getMessage());
                e.printStackTrace();
            }

            animal.setFotografia(caminhoFoto);

            // Atualizar na base de dados
            boolean success = animalDAO.updateAnimal(animal);
            if (success) {
                response.sendRedirect("animal?action=view&id=" + animal.getIdAnimal());
            } else {
                request.setAttribute("errorMessage", "Erro ao atualizar animal");
                request.getRequestDispatcher("editar_animal.jsp").forward(request, response);
            }
        }
    }

    private String extractFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        String[] items = contentDisp.split(";");
        for (String s : items) {
            if (s.trim().startsWith("filename")) {
                // Remove aspas e espaços: filename="photo.jpg" -> photo.jpg
                return s.substring(s.indexOf("=") + 2, s.length() - 1);
            }
        }
        return "unknown_" + System.currentTimeMillis();
    }

    private String escapeJson(String s) {
        if (s == null) return "";
        return s.replace("\\", "\\\\")
                .replace("\"", "\\\"")
                .replace("\n", "\\n")
                .replace("\r", "\\r")
                .replace("\t", "\\t");
    }
}
