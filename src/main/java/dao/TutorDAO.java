package dao;

import model.Tutor;
import util.DbConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TutorDAO {

    public Tutor getTutorByNif(int nif) {
        String sql = "SELECT c.*, e.nif AS empNif, e.capitalSocial AS capitalSocial " +
                "FROM cliente c LEFT JOIN empresa e ON c.nif = e.nif " +
                "WHERE c.nif = ?";
        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, String.valueOf(nif));
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToTutor(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Tutor> getAllTutores() {
        List<Tutor> tutores = new ArrayList<>();
        String sql = "SELECT c.*, e.nif AS empNif, e.capitalSocial AS capitalSocial " +
                "FROM cliente c LEFT JOIN empresa e ON c.nif = e.nif";
        try (Connection conn = DbConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                tutores.add(mapResultSetToTutor(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return tutores;
    }

    public boolean insertTutor(Tutor tutor) {
        String sql = "INSERT INTO cliente (nif, nomeCompleto, prefLinguCult, distrito, " +
                "freguesia, concelho, moradaCompleta) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, tutor.getNif());
            ps.setString(2, tutor.getNomeCompleto());
            ps.setString(3, tutor.getPrefLinguCult());
            ps.setString(4, tutor.getDistrito());
            ps.setString(5, tutor.getFreguesia());
            ps.setString(6, tutor.getConcelho());
            ps.setString(7, tutor.getMoradaCompleta());
            int inserted = ps.executeUpdate();
            if (inserted > 0) {
                insertEmpresaIfNeeded(conn, tutor);
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    private void insertEmpresaIfNeeded(Connection conn, Tutor tutor) throws SQLException {
        if (!tutor.isEmpresa()) {
            return;
        }
        String sqlEmp = "INSERT INTO empresa (nif, capitalSocial) VALUES (?, ?)";
        try (PreparedStatement psEmp = conn.prepareStatement(sqlEmp)) {
            psEmp.setString(1, tutor.getNif());
            if (tutor.getCapitalSocial() != null) {
                psEmp.setDouble(2, tutor.getCapitalSocial());
            } else {
                psEmp.setNull(2, Types.DOUBLE);
            }
            psEmp.executeUpdate();
        }
    }

    public boolean updateTutor(Tutor tutor) {
        String sql = "UPDATE cliente SET nomeCompleto = ?, prefLinguCult = ?, distrito = ?, " +
                "freguesia = ?, concelho = ?, moradaCompleta = ? WHERE nif = ?";
        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, tutor.getNomeCompleto());
            ps.setString(2, tutor.getPrefLinguCult());
            ps.setString(3, tutor.getDistrito());
            ps.setString(4, tutor.getFreguesia());
            ps.setString(5, tutor.getConcelho());
            ps.setString(6, tutor.getMoradaCompleta());
            ps.setString(7, tutor.getNif());
            int updated = ps.executeUpdate();
            if (updated > 0) {
                upsertEmpresa(conn, tutor);
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    private void upsertEmpresa(Connection conn, Tutor tutor) throws SQLException {
        if (!tutor.isEmpresa()) {
            try (PreparedStatement psDel = conn.prepareStatement("DELETE FROM empresa WHERE nif = ?")) {
                psDel.setString(1, tutor.getNif());
                psDel.executeUpdate();
            }
            return;
        }

        String updateSql = "UPDATE empresa SET capitalSocial = ? WHERE nif = ?";
        try (PreparedStatement psUpd = conn.prepareStatement(updateSql)) {
            if (tutor.getCapitalSocial() != null) {
                psUpd.setDouble(1, tutor.getCapitalSocial());
            } else {
                psUpd.setNull(1, Types.DOUBLE);
            }
            psUpd.setString(2, tutor.getNif());
            int updated = psUpd.executeUpdate();
            if (updated == 0) {
                insertEmpresaIfNeeded(conn, tutor);
            }
        }
    }

    public boolean updateId(Tutor tutor, int id) {
        String sql = "UPDATE cliente SET idUtilizador = ? WHERE nif = ?";
        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.setString(2, tutor.getNif());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public int getIdUtilizadorByNif(int nif) {
        String sql = "SELECT idUtilizador FROM cliente WHERE nif = ?";
        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, nif);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("idUtilizador");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return -1;
    }

    public int getNifByIdUtilizador(int id) {
        String sql = "SELECT nif FROM cliente WHERE idUtilizador = ?";
        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("nif");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return -1;
    }

    public List<String> getTutoresComAnimaisExcessoPeso() {
        List<String> tutores = new ArrayList<>();
        String sql = "SELECT c.nomeCompleto, COUNT(*) AS qtd_animais_excesso " +
                "FROM cliente c " +
                "JOIN ficha f ON c.nif = f.nifCliente " +
                "JOIN raca r ON f.raca = r.nomeRaca AND f.especie = r.nomeCientificoEspecie " +
                "WHERE f.peso > r.pesoAdulto " +
                "GROUP BY c.nif, c.nomeCompleto " +
                "ORDER BY c.nomeCompleto";

        try (Connection conn = DbConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                tutores.add(rs.getString("nomeCompleto") + " - " +
                        rs.getInt("qtd_animais_excesso") + " animais com excesso de peso");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return tutores;
    }

    public List<String> getTutoresComMaisCancelamentos() {
        List<String> tutores = new ArrayList<>();
        String sql = "SELECT c.nomeCompleto, COUNT(*) AS qtd_cancelamentos " +
                "FROM cliente c " +
                "JOIN ficha f ON c.nif = f.nifCliente " +
                "JOIN servico s ON f.idAnimal = s.idAnimal " +
                "WHERE s.estado = 'Cancelado' " +
                "  AND s.dataHora >= DATE_SUB(CURDATE(), INTERVAL 3 MONTH) " +
                "GROUP BY c.nif, c.nomeCompleto " +
                "HAVING COUNT(*) > 0 " +
                "ORDER BY qtd_cancelamentos DESC, c.nomeCompleto";

        try (Connection conn = DbConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                tutores.add(rs.getString("nomeCompleto") + " - " +
                        rs.getInt("qtd_cancelamentos") + " cancelamentos");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return tutores;
    }

    private Tutor mapResultSetToTutor(ResultSet rs) throws SQLException {
        Tutor tutor = new Tutor();
        tutor.setNif(rs.getString("nif"));
        tutor.setNomeCompleto(rs.getString("nomeCompleto"));
        tutor.setPrefLinguCult(rs.getString("prefLinguCult"));
        tutor.setDistrito(rs.getString("distrito"));
        tutor.setFreguesia(rs.getString("freguesia"));
        tutor.setConcelho(rs.getString("concelho"));
        tutor.setMoradaCompleta(rs.getString("moradaCompleta"));

        // Colunas opcionais da tabela empresa
        boolean hasEmp = hasColumn(rs, "empNif");
        tutor.setEmpresa(hasEmp && rs.getString("empNif") != null);

        Double cap = null;
        if (hasColumn(rs, "capitalSocial")) {
            Object capObj = rs.getObject("capitalSocial");
            cap = capObj != null ? rs.getDouble("capitalSocial") : null;
        } else if (hasColumn(rs, "capSocial")) {
            Object capObj = rs.getObject("capSocial");
            cap = capObj != null ? rs.getDouble("capSocial") : null;
        }
        tutor.setCapitalSocial(cap);
        return tutor;
    }

    // Verifica se a coluna existe no ResultSet atual
    private boolean hasColumn(ResultSet rs, String columnLabel) {
        try {
            ResultSetMetaData meta = rs.getMetaData();
            for (int i = 1; i <= meta.getColumnCount(); i++) {
                if (columnLabel.equalsIgnoreCase(meta.getColumnLabel(i))) {
                    return true;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}
