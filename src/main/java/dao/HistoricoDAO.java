package dao;

import model.Historico;
import util.DbConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class HistoricoDAO {

    public List<Historico> getHistoricoByAnimal(int idAnimal) {
        List<Historico> historicos = new ArrayList<>();
        String sql = "SELECT * FROM servico WHERE idAnimal = ? ORDER BY dataHora DESC";

        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idAnimal);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    historicos.add(mapResultSetToHistorico(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return historicos;
    }

    private Historico mapResultSetToHistorico(ResultSet rs) throws SQLException {
        Historico historico = new Historico();
        historico.setIdAnimal(rs.getInt("idAnimal"));
        historico.setDescricao(rs.getString("descricao"));
        historico.setDataHora(rs.getString("dataHora"));
        historico.setLocalidadeClinica(rs.getString("localidadeClinica"));
        historico.setCusto(rs.getDouble("custo"));
        historico.setAvaliacao(rs.getString("avaliacao"));
        historico.setEstado(rs.getString("estado"));
        return historico;
    }

}
