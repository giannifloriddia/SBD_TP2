package dao;

import model.AnimalNode;
import util.DbConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

public class RelatorioDAO {

    public String getIdadeAnimal(int idAnimal) {
        String sql = "SELECT " +
                "TIMESTAMPDIFF(DAY, dataNascimento, CURDATE()) AS dias, " +
                "TIMESTAMPDIFF(WEEK, dataNascimento, CURDATE()) AS semanas, " +
                "TIMESTAMPDIFF(MONTH, dataNascimento, CURDATE()) AS meses, " +
                "TIMESTAMPDIFF(YEAR, dataNascimento, CURDATE()) AS anos " +
                "FROM ficha WHERE idAnimal = ?";
        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idAnimal);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    int anos = rs.getInt("anos");
                    int meses = rs.getInt("meses");
                    int semanas = rs.getInt("semanas");
                    int dias = rs.getInt("dias");
                    String escalao = getEscalaoEtario(anos);
                    return String.format("Idade: %d anos, %d meses, %d semanas, %d dias - Escalão: %s",
                            anos, meses, semanas, dias, escalao);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return "Idade não encontrada";
    }

    private String getEscalaoEtario(int anos) {
        if (anos < 1) return "bebé";
        if (anos < 3) return "jovem";
        if (anos < 8) return "adulto";
        return "idoso";
    }

    public AnimalNode getArvoreGenealogica(int idAnimal) {
        String sql = "WITH RECURSIVE arvore_ancestrais AS ( " +
                "  SELECT f.idAnimal, f.nome, fil.pai, fil.mae, 0 AS nivel " +
                "  FROM ficha f " +
                "  LEFT JOIN filiacao fil ON f.idAnimal = fil.idAnimal " +
                "  WHERE f.idAnimal = ? " +
                "  UNION ALL " +
                "  SELECT fp.idAnimal, fp.nome, filp.pai, filp.mae, aa.nivel + 1 " +
                "  FROM arvore_ancestrais aa " +
                "  JOIN ficha fp ON (aa.pai = fp.idAnimal OR aa.mae = fp.idAnimal) " +
                "  LEFT JOIN filiacao filp ON fp.idAnimal = filp.idAnimal " +
                "  WHERE aa.nivel < 3 " + // Limita a 4 gerações (0-3)
                ") " +
                "SELECT * FROM arvore_ancestrais ORDER BY nivel";

        Map<Integer, AnimalNode> nodeMap = new HashMap<>();
        AnimalNode raiz = null;

        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idAnimal);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    int id = rs.getInt("idAnimal");
                    String nome = rs.getString("nome");
                    Integer paiId = rs.getObject("pai", Integer.class);
                    Integer maeId = rs.getObject("mae", Integer.class);
                    int nivel = rs.getInt("nivel");

                    AnimalNode node = nodeMap.computeIfAbsent(id, k -> new AnimalNode(id, nome));

                    if (nivel == 0) {
                        raiz = node; // Animal consultado
                    }

                    // Conectar pais
                    if (paiId != null) {
                        AnimalNode pai = nodeMap.computeIfAbsent(paiId, k -> new AnimalNode(paiId, null));
                        node.setPai(pai);
                    }
                    if (maeId != null) {
                        AnimalNode mae = nodeMap.computeIfAbsent(maeId, k -> new AnimalNode(maeId, null));
                        node.setMae(mae);
                    }
                }

                // Segunda passagem: preencher nomes dos ancestrais
                String sqlNomes = "SELECT idAnimal, nome FROM ficha WHERE idAnimal IN (" +
                        nodeMap.keySet().stream()
                                .map(String::valueOf)
                                .collect(Collectors.joining(",")) + ")";
                try (Statement stmt = conn.createStatement();
                     ResultSet rsNomes = stmt.executeQuery(sqlNomes)) {
                    while (rsNomes.next()) {
                        int id = rsNomes.getInt("idAnimal");
                        String nome = rsNomes.getString("nome");
                        if (nodeMap.containsKey(id)) {
                            nodeMap.get(id).setNome(nome);
                        }
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return raiz;
    }


    public List<String> getAnimaisUltrapassaramExpectativa() {
        List<String> resultado = new ArrayList<>();
        String sql = "SELECT f.nome, f.dataNascimento, r.expectativaVida, " +
                "TIMESTAMPDIFF(YEAR, f.dataNascimento, CURDATE()) AS idadeAtual " +
                "FROM ficha f " +
                "JOIN raca r ON f.raca = r.nomeRaca AND f.especie = r.nomeCientificoEspecie " +
                "WHERE TIMESTAMPDIFF(YEAR, f.dataNascimento, CURDATE()) > r.expectativaVida " +
                "ORDER BY idadeAtual DESC";
        try (Connection conn = DbConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                resultado.add(rs.getString("nome") + " - Idade: " + rs.getInt("idadeAtual") +
                        " anos (Expectativa: " + rs.getInt("expectativaVida") + " anos)");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return resultado;
    }

    public List<String> getHistoricoClinicoCompleto(int idAnimal) {
        List<String> historico = new ArrayList<>();
        String sql = "SELECT dataHora, descricao, estado FROM servico " +
                "WHERE idAnimal = ? AND estado = 'Realizado' " +
                "ORDER BY dataHora DESC";
        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idAnimal);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    historico.add(rs.getTimestamp("dataHora") + " - " + rs.getString("descricao"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return historico;
    }
}
