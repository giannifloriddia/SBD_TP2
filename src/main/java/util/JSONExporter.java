package util;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.JsonArray;
import com.google.gson.JsonObject;
import model.Animal;
import model.Servico;

import java.util.List;

public class JSONExporter {

    public static String exportCompletoToJSON(Animal animal, List<Servico> servicos) {
        Gson gson = new GsonBuilder().setPrettyPrinting().create();
        JsonObject root = new JsonObject();

        JsonObject ficha = new JsonObject();
        ficha.addProperty("id", animal.getIdAnimal());
        ficha.addProperty("nome", animal.getNome());
        ficha.addProperty("transponder", animal.getnTransponder());
        ficha.addProperty("especie", animal.getEspecie());
        ficha.addProperty("raca", animal.getRaca());
        ficha.addProperty("sexo", animal.getSexo());
        ficha.addProperty("dataNascimento", animal.getDataNascimento() != null ? animal.getDataNascimento().toString() : null);
        ficha.addProperty("estadoReprodutivo", animal.getEstadoReprodutivo());
        ficha.addProperty("peso", animal.getPeso());
        ficha.addProperty("nifCliente", animal.getNifCliente());
        root.add("fichaAnimal", ficha);

        JsonArray historicoArray = new JsonArray();
        for (Servico s : servicos) {
            JsonObject sObj = new JsonObject();

            sObj.addProperty("dataHora", s.getDataHora() != null ? s.getDataHora().toString() : null);
            sObj.addProperty("localidade", s.getLocalidadeClinica());
            sObj.addProperty("estado", s.getEstado());
            sObj.addProperty("descricao", s.getDescricao());
            sObj.addProperty("custo", s.getCusto());
            sObj.addProperty("veterinarioEscalado", s.getVeterinarioEscalado());
            sObj.addProperty("diaServico", s.getDiaServico() != null ? s.getDiaServico().toString() : null);
            sObj.addProperty("avaliacao", s.getAvaliacao());

            historicoArray.add(sObj);
        }
        root.add("historicoServicos", historicoArray);

        return gson.toJson(root);
    }
}
