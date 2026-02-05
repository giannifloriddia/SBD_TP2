package util;

import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import model.Animal;
import model.Servico;

import java.sql.Date;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

public class JSONImporter {

    public static ImportResult importFromJSON(String jsonContent) throws Exception {
        JsonObject root = JsonParser.parseString(jsonContent).getAsJsonObject();
        ImportResult result = new ImportResult();

        if (root.has("fichaAnimal")) {
            JsonObject fichaObj = root.getAsJsonObject("fichaAnimal");
            Animal animal = new Animal();

            animal.setIdAnimal(getInt(fichaObj, "id"));
            animal.setNome(getString(fichaObj, "nome"));
            animal.setnTransponder(getString(fichaObj, "transponder"));
            animal.setEspecie(getString(fichaObj, "especie"));
            animal.setRaca(getString(fichaObj, "raca"));
            animal.setSexo(getString(fichaObj, "sexo"));

            if (fichaObj.has("dataNascimento")) {
                String dataNasc = fichaObj.get("dataNascimento").getAsString();
                if (dataNasc != null && !dataNasc.isEmpty()) {
                    animal.setDataNascimento(Date.valueOf(dataNasc));
                }
            }

            animal.setEstadoReprodutivo(getString(fichaObj, "estadoReprodutivo"));
            animal.setPeso(getFloat(fichaObj, "peso"));
            animal.setNifCliente(getString(fichaObj, "nifCliente"));

            result.animal = animal;
        }


        List<Servico> servicos = new ArrayList<>();

        if (root.has("historicoServicos")) {
            JsonArray servicosArray = root.getAsJsonArray("historicoServicos");

            for (JsonElement elem : servicosArray) {
                JsonObject sObj = elem.getAsJsonObject();
                Servico servico = new Servico();

                String dataHoraStr = getString(sObj, "dataHora");
                if (dataHoraStr != null && !dataHoraStr.isEmpty()) {
                    servico.setDataHora(Timestamp.valueOf(dataHoraStr));
                }

                servico.setLocalidadeClinica(getString(sObj, "localidade"));
                servico.setEstado(getString(sObj, "estado"));
                servico.setDescricao(getString(sObj, "descricao"));
                servico.setCusto(getFloat(sObj, "custo"));
                servico.setVeterinarioEscalado(getInt(sObj, "veterinarioEscalado"));

                String diaServicoStr = getString(sObj, "diaServico");
                if (diaServicoStr != null && !diaServicoStr.isEmpty()) {
                    servico.setDiaServico(Date.valueOf(diaServicoStr));
                }

                servico.setAvaliacao(getString(sObj, "avaliacao"));
                servico.setIdAnimal(result.animal.getIdAnimal());

                servicos.add(servico);
            }
        }

        result.servicos = servicos;
        return result;
    }

    private static String getString(JsonObject obj, String key) {
        return obj.has(key) && !obj.get(key).isJsonNull()
                ? obj.get(key).getAsString()
                : null;
    }

    private static int getInt(JsonObject obj, String key) {
        return obj.has(key) && !obj.get(key).isJsonNull()
                ? obj.get(key).getAsInt()
                : 0;
    }

    private static float getFloat(JsonObject obj, String key) {
        return obj.has(key) && !obj.get(key).isJsonNull()
                ? obj.get(key).getAsFloat()
                : 0.0f;
    }

    public static class ImportResult {
        public Animal animal;
        public List<Servico> servicos;
    }
}
