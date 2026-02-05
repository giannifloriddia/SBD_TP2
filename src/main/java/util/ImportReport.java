package util;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class ImportReport {

    private final Map<String, CampoAlterado> camposAlterados = new HashMap<>();
    // DETALHES DOS SERVIÇOS
    private final List<ServicoImportStatus> servicosStatus = new ArrayList<>();
    // INFORMAÇÃO DO ANIMAL
    private int animalId;
    private String animalNome;
    private boolean animalAtualizado;
    // RESUMO
    private int servicosNovos = 0;
    private int servicosDuplicados = 0;
    private int servicosFalhou = 0;

    public int getAnimalId() {
        return animalId;
    }

    public void setAnimalId(int animalId) {
        this.animalId = animalId;
    }

    public String getAnimalNome() {
        return animalNome;
    }

    public void setAnimalNome(String animalNome) {
        this.animalNome = animalNome;
    }

    public boolean isAnimalAtualizado() {
        return animalAtualizado;
    }

    public void setAnimalAtualizado(boolean animalAtualizado) {
        this.animalAtualizado = animalAtualizado;
    }

    public Map<String, CampoAlterado> getCamposAlterados() {
        return camposAlterados;
    }

    public void addCampoAlterado(String campo, String valorAntigo, String valorNovo) {
        if (!valorAntigo.equals(valorNovo)) {
            camposAlterados.put(campo, new CampoAlterado(valorAntigo, valorNovo));
        }
    }

    public List<ServicoImportStatus> getServicosStatus() {
        return servicosStatus;
    }

    public void addServicoStatus(String dataHora, String descricao, String status, String motivo, String solucao) {
        servicosStatus.add(new ServicoImportStatus(dataHora, descricao, status, motivo, solucao));

        // Atualizar contadores
        switch (status) {
            case "SUCCESS":
                servicosNovos++;
                break;
            case "DUPLICATE":
                servicosDuplicados++;
                break;
            case "FAILED":
                servicosFalhou++;
                break;
        }
    }

    public int getServicosNovos() {
        return servicosNovos;
    }

    public int getServicosDuplicados() {
        return servicosDuplicados;
    }

    public int getServicosFalhou() {
        return servicosFalhou;
    }

    // CLASSES INTERNAS
    public static class CampoAlterado {
        public String valorAntigo;
        public String valorNovo;

        public CampoAlterado(String valorAntigo, String valorNovo) {
            this.valorAntigo = valorAntigo;
            this.valorNovo = valorNovo;
        }
    }

    public static class ServicoImportStatus {
        public String dataHora;
        public String descricao;
        public String status; // SUCCESS, DUPLICATE, FAILED
        public String motivo; // Razão do status
        public String solucao; // Sugestão para resolver

        public ServicoImportStatus(String dataHora, String descricao, String status, String motivo, String solucao) {
            this.dataHora = dataHora;
            this.descricao = descricao;
            this.status = status;
            this.motivo = motivo;
            this.solucao = solucao;
        }
    }
}
