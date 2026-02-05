package dao;

import model.Servico;
import util.DbConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;


public class ServicoDAO {

    // Agendar serviço completo (tabela servico + tabela específica)
    public boolean agendarServicoCompleto(Servico servico, String tipoServico, Map<String, Object> dadosEspecificos) {
        Connection conn = null;
        try {
            conn = DbConnection.getConnection();
            conn.setAutoCommit(false); // Iniciar transação

            // 1. INSERT na tabela servico (base)
            String sqlServico = "INSERT INTO servico (dataHora, localidadeClinica, estado, descricao, custo, " + "veterinarioEscalado, diaServico, avaliacao, idAnimal) " + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

            try (PreparedStatement psServico = conn.prepareStatement(sqlServico)) {
                psServico.setTimestamp(1, servico.getDataHora());
                psServico.setString(2, servico.getLocalidadeClinica());
                psServico.setString(3, "Agendado");
                psServico.setString(4, servico.getDescricao());
                psServico.setFloat(5, servico.getCusto());
                psServico.setInt(6, servico.getVeterinarioEscalado());
                psServico.setDate(7, servico.getDiaServico());
                psServico.setString(8, servico.getAvaliacao());
                psServico.setInt(9, servico.getIdAnimal());

                int rowsServico = psServico.executeUpdate();
                if (rowsServico == 0) {
                    conn.rollback();
                    return false;
                }
            }

            // 2. INSERT na tabela específica baseado no tipo
            boolean sucessoEspecifico;

            switch (tipoServico) {
                case "consulta":
                    sucessoEspecifico = inserirConsulta(conn, servico, dadosEspecificos);
                    break;
                case "vacinacao":
                    sucessoEspecifico = inserirVacinacao(conn, servico, dadosEspecificos);
                    break;
                case "cirurgia":
                    sucessoEspecifico = inserirCirurgia(conn, servico, dadosEspecificos);
                    break;
                case "exame-fisico":
                    sucessoEspecifico = inserirExameFisico(conn, servico, dadosEspecificos);
                    break;
                case "desparasitacao":
                    sucessoEspecifico = inserirDesparasitacao(conn, servico, dadosEspecificos);
                    break;
                case "exame-complementar":
                    sucessoEspecifico = inserirExameComplementar(conn, servico, dadosEspecificos);
                    break;
                case "tratamento-terapeutico":
                    sucessoEspecifico = inserirTratamentoTerapeutico(conn, servico, dadosEspecificos);
                    break;
                default:
                    conn.rollback();
                    return false;
            }

            if (sucessoEspecifico) {
                conn.commit(); // Confirmar transação
                return true;
            } else {
                conn.rollback();
                return false;
            }

        } catch (SQLException e) {
            e.printStackTrace();
            try {
                if (conn != null) conn.rollback();
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            return false;
        } finally {
            try {
                if (conn != null) {
                    conn.setAutoCommit(true);
                    conn.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    private boolean inserirConsulta(Connection conn, Servico servico, Map<String, Object> dados) throws SQLException {
        String sql = "INSERT INTO consulta (dataHora, localidadeClinica, motivo, diagnostico) VALUES (?, ?, ?, ?)";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setTimestamp(1, servico.getDataHora());
            ps.setString(2, servico.getLocalidadeClinica());
            ps.setString(3, (String) dados.get("motivo"));
            ps.setString(4, (String) dados.get("diagnostico"));

            int rows = ps.executeUpdate();
            if (rows == 0) return false;

            if (dados.containsKey("sintomas")) {
                @SuppressWarnings("unchecked") List<String> sintomas = (List<String>) dados.get("sintomas");
                inserirSintomas(conn, servico, sintomas);
            }

            if (dados.containsKey("medicacao")) {
                @SuppressWarnings("unchecked") List<String> medicacao = (List<String>) dados.get("medicacao");
                inserirMedicacao(conn, servico, medicacao);
            }

            return true;
        }
    }

    private void inserirSintomas(Connection conn, Servico servico, List<String> sintomas) throws SQLException {
        String sql = "INSERT INTO sintomas (dataHora, localidadeClinica, sintoma) VALUES (?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            for (String sintoma : sintomas) {
                ps.setTimestamp(1, servico.getDataHora());
                ps.setString(2, servico.getLocalidadeClinica());
                ps.setString(3, sintoma.trim());
                ps.addBatch();
            }
            ps.executeBatch();
        }
    }

    private void inserirMedicacao(Connection conn, Servico servico, List<String> medicacao) throws SQLException {
        String sql = "INSERT INTO medic_prescrit (dataHora, localidadeClinica, medicacao) VALUES (?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            for (String med : medicacao) {
                ps.setTimestamp(1, servico.getDataHora());
                ps.setString(2, servico.getLocalidadeClinica());
                ps.setString(3, med.trim());
                ps.addBatch();
            }
            ps.executeBatch();
        }
    }

    private boolean inserirVacinacao(Connection conn, Servico servico, Map<String, Object> dados) throws SQLException {
        String sql = "INSERT INTO vacinacao (dataHora, localidadeClinica, fabricante, tipo) VALUES (?, ?, ?, ?)";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setTimestamp(1, servico.getDataHora());
            ps.setString(2, servico.getLocalidadeClinica());
            ps.setString(3, (String) dados.get("fabricante"));
            ps.setString(4, (String) dados.get("tipo"));
            return ps.executeUpdate() > 0;
        }
    }

    private boolean inserirCirurgia(Connection conn, Servico servico, Map<String, Object> dados) throws SQLException {
        String sql = "INSERT INTO cirurgia (dataHora, localidadeClinica, tipo, notaPos) VALUES (?, ?, ?, ?)";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setTimestamp(1, servico.getDataHora());
            ps.setString(2, servico.getLocalidadeClinica());
            ps.setString(3, (String) dados.get("tipo"));
            ps.setString(4, (String) dados.get("notaPos"));
            return ps.executeUpdate() > 0;
        }
    }

    private boolean inserirExameFisico(Connection conn, Servico servico, Map<String, Object> dados) throws SQLException {
        String sql = "INSERT INTO exame_fisico (dataHora, localidadeClinica, temperatura, freqRespiratoria, freqCardiaca, peso) " + "VALUES (?, ?, ?, ?, ?, ?)";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setTimestamp(1, servico.getDataHora());
            ps.setString(2, servico.getLocalidadeClinica());
            ps.setFloat(3, (Float) dados.get("temperatura"));
            ps.setFloat(4, (Float) dados.get("freqRespiratoria"));
            ps.setFloat(5, (Float) dados.get("freqCardiaca"));
            ps.setFloat(6, (Float) dados.get("peso"));
            return ps.executeUpdate() > 0;
        }
    }

    private boolean inserirDesparasitacao(Connection conn, Servico servico, Map<String, Object> dados) throws SQLException {
        String sql = "INSERT INTO desparasitacao (dataHora, localidadeClinica, tipo) VALUES (?, ?, ?)";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setTimestamp(1, servico.getDataHora());
            ps.setString(2, servico.getLocalidadeClinica());
            ps.setString(3, (String) dados.get("tipo"));

            int rows = ps.executeUpdate();
            if (rows == 0) return false;

            if (dados.containsKey("produtos")) {
                @SuppressWarnings("unchecked") List<String> produtos = (List<String>) dados.get("produtos");
                inserirProdutos(conn, servico, produtos);
            }

            return true;
        }
    }

    private void inserirProdutos(Connection conn, Servico servico, List<String> produtos) throws SQLException {
        String sql = "INSERT INTO produtos_usados (dataHora, localidadeClinica, produto) VALUES (?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            for (String produto : produtos) {
                ps.setTimestamp(1, servico.getDataHora());
                ps.setString(2, servico.getLocalidadeClinica());
                ps.setString(3, produto.trim());
                ps.addBatch();
            }
            ps.executeBatch();
        }
    }

    private boolean inserirExameComplementar(Connection conn, Servico servico, Map<String, Object> dados) throws SQLException {
        String sql = "INSERT INTO exame_complementar (dataHora, localidadeClinica, tipo) VALUES (?, ?, ?)";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setTimestamp(1, servico.getDataHora());
            ps.setString(2, servico.getLocalidadeClinica());
            ps.setString(3, (String) dados.get("tipo"));

            int rows = ps.executeUpdate();
            if (rows == 0) return false;

            if (dados.containsKey("resultado")) {
                inserirResultado(conn, servico, (String) dados.get("resultado"), (String) dados.get("tipo"));
            }

            return true;
        }
    }

    private void inserirResultado(Connection conn, Servico servico, String resultado, String tipoExame) throws SQLException {
        String sql = "INSERT INTO resultados (dataHora, localidadeClinica, tipoExame, resultado) VALUES (?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setTimestamp(1, servico.getDataHora());
            ps.setString(2, servico.getLocalidadeClinica());
            ps.setString(3, tipoExame);
            ps.setString(4, resultado);
            ps.executeUpdate();
        }
    }

    private boolean inserirTratamentoTerapeutico(Connection conn, Servico servico, Map<String, Object> dados) throws SQLException {
        String sql = "INSERT INTO tratamento_terapeutico (dataHora, localidadeClinica, descricao) VALUES (?, ?, ?)";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setTimestamp(1, servico.getDataHora());
            ps.setString(2, servico.getLocalidadeClinica());
            ps.setString(3, (String) dados.get("descricao"));
            return ps.executeUpdate() > 0;
        }
    }


    public boolean agendarServico(Servico servico) {
        String sql = "INSERT INTO servico (dataHora, localidadeClinica, estado, descricao, custo, " + "veterinarioEscalado, diaServico, avaliacao, idAnimal) " + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DbConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setTimestamp(1, servico.getDataHora());
            ps.setString(2, servico.getLocalidadeClinica());
            ps.setString(3, "Agendado"); // Estado inicial
            ps.setString(4, servico.getDescricao());
            ps.setFloat(5, servico.getCusto());
            ps.setInt(6, servico.getVeterinarioEscalado());
            ps.setDate(7, servico.getDiaServico());
            ps.setString(8, servico.getAvaliacao());
            ps.setInt(9, servico.getIdAnimal());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean cancelarServico(Timestamp dataHora, String localidadeClinica) {
        String sql = "UPDATE servico SET estado = 'Cancelado' WHERE dataHora = ? AND localidadeClinica = ?";
        try (Connection conn = DbConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setTimestamp(1, dataHora);
            ps.setString(2, localidadeClinica);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Reagendar serviço (atualiza tabela servico + tabelas específicas em transação)
    public boolean reagendarServico(Timestamp dataHoraAntiga, String localidadeAntiga, Timestamp dataHoraNova, String localidadeNova) {
        Connection conn = null;
        try {
            conn = DbConnection.getConnection();
            conn.setAutoCommit(false); // Iniciar transação

            // 1. Buscar os dados do serviço antigo
            Servico servicoAntigo = null;
            String sqlSelect = "SELECT * FROM servico WHERE dataHora = ? AND localidadeClinica = ?";
            try (PreparedStatement ps = conn.prepareStatement(sqlSelect)) {
                ps.setTimestamp(1, dataHoraAntiga);
                ps.setString(2, localidadeAntiga);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        servicoAntigo = new Servico();
                        servicoAntigo.setDataHora(rs.getTimestamp("dataHora"));
                        servicoAntigo.setLocalidadeClinica(rs.getString("localidadeClinica"));
                        servicoAntigo.setEstado(rs.getString("estado"));
                        servicoAntigo.setDescricao(rs.getString("descricao"));
                        servicoAntigo.setCusto(rs.getFloat("custo"));
                        servicoAntigo.setVeterinarioEscalado(rs.getInt("veterinarioEscalado"));
                        servicoAntigo.setDiaServico(rs.getDate("diaServico"));
                        servicoAntigo.setAvaliacao(rs.getString("avaliacao"));
                        servicoAntigo.setIdAnimal(rs.getInt("idAnimal"));
                    }
                }
            }

            if (servicoAntigo == null) {
                conn.rollback();
                return false;
            }

            // 2. Inserir novo registo em servico com nova dataHora/localidade
            String sqlInsert = "INSERT INTO servico (dataHora, localidadeClinica, estado, descricao, custo, " + "veterinarioEscalado, diaServico, avaliacao, idAnimal) " + "VALUES (?, ?, 'Re-agendado', ?, ?, ?, ?, ?, ? )";
            java.sql.Date diaServicoNovo = new java.sql.Date(dataHoraNova.getTime());

            // Garantir que existe horário definido para a nova data/localidade (FK horario)
            String sqlCheckHorario = "SELECT 1 FROM horario WHERE dataVigor = ? AND localidadeClinica = ?";
            try (PreparedStatement ps = conn.prepareStatement(sqlCheckHorario)) {
                ps.setDate(1, diaServicoNovo);
                ps.setString(2, localidadeNova);
                try (ResultSet rs = ps.executeQuery()) {
                    if (!rs.next()) {
                        conn.rollback();
                        return false;
                    }
                }
            }

            try (PreparedStatement ps = conn.prepareStatement(sqlInsert)) {
                ps.setTimestamp(1, dataHoraNova);
                ps.setString(2, localidadeNova);
                ps.setString(3, servicoAntigo.getDescricao());
                ps.setFloat(4, servicoAntigo.getCusto());
                ps.setInt(5, servicoAntigo.getVeterinarioEscalado());
                ps.setDate(6, diaServicoNovo);
                ps.setString(7, servicoAntigo.getAvaliacao());
                ps.setInt(8, servicoAntigo.getIdAnimal());
                ps.executeUpdate();
            }

            // 3. Atualizar tabelas específicas para apontar para a nova chave

            // Tabelas que referenciam diretamente servico
            String[] tabelasPai = {"consulta", "vacinacao", "cirurgia", "exame_fisico", "desparasitacao", "exame_complementar", "tratamento_terapeutico", "resultados"          // FK para servico
            };

            for (String tabela : tabelasPai) {
                String sqlUpdate = "UPDATE " + tabela + " SET dataHora = ?, localidadeClinica = ? " + "WHERE dataHora = ? AND localidadeClinica = ?";
                try (PreparedStatement ps = conn.prepareStatement(sqlUpdate)) {
                    ps.setTimestamp(1, dataHoraNova);
                    ps.setString(2, localidadeNova);
                    ps.setTimestamp(3, dataHoraAntiga);
                    ps.setString(4, localidadeAntiga);
                    ps.executeUpdate();
                }
            }

            // Tabelas filhas (que referenciam consulta ou desparasitacao)
            String[] tabelasFilhas = {
                    "sintomas",
                    "medic_prescrit",
                    "produtos_usados"
            };

            for (String tabela : tabelasFilhas) {
                String sqlUpdate = "UPDATE " + tabela + " SET dataHora = ?, localidadeClinica = ? " + "WHERE dataHora = ? AND localidadeClinica = ?";
                try (PreparedStatement ps = conn.prepareStatement(sqlUpdate)) {
                    ps.setTimestamp(1, dataHoraNova);
                    ps.setString(2, localidadeNova);
                    ps.setTimestamp(3, dataHoraAntiga);
                    ps.setString(4, localidadeAntiga);
                    ps.executeUpdate();
                }
            }

            // 4. Eliminar o registo antigo de servico
            String sqlDelete = "DELETE FROM servico WHERE dataHora = ? AND localidadeClinica = ?";
            try (PreparedStatement ps = conn.prepareStatement(sqlDelete)) {
                ps.setTimestamp(1, dataHoraAntiga);
                ps.setString(2, localidadeAntiga);
                ps.executeUpdate();
            }

            conn.commit();
            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            try {
                if (conn != null) {
                    conn.rollback();
                }
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            return false;
        } finally {
            try {
                if (conn != null) {
                    conn.setAutoCommit(true);
                    conn.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    public List<Servico> getServicosPorVeterinario(int nLicenca) {
        List<Servico> servicos = new ArrayList<>();
        String query = "SELECT * FROM servico WHERE veterinarioEscalado = ? " + "AND diaServico = CURDATE() " +
                "ORDER BY dataHora ASC";

        try (Connection conn = DbConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setInt(1, nLicenca);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Servico s = new Servico();
                s.setDataHora(rs.getTimestamp("dataHora"));
                s.setLocalidadeClinica(rs.getString("localidadeClinica"));
                s.setEstado(rs.getString("estado"));
                s.setDescricao(rs.getString("descricao"));
                s.setCusto(rs.getFloat("custo"));
                s.setIdAnimal(rs.getInt("idAnimal"));
                servicos.add(s);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return servicos;
    }


    public List<Servico> getServicosPorAnimal(int idAnimal) {
        List<Servico> servicos = new ArrayList<>();
        String sql = "SELECT * FROM servico WHERE idAnimal = ? ORDER BY dataHora DESC";
        try (Connection conn = DbConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idAnimal);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    servicos.add(mapResultSetToServico(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return servicos;
    }

    public List<String> getAgendamentosProximaSemana() {
        List<String> agendamentos = new ArrayList<>();
        String sql = "SELECT s.descricao, COUNT(*) AS quantidade " + "FROM servico s " + "WHERE s.estado = 'Agendado' " + "  AND s.dataHora BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 7 DAY) " + "GROUP BY s.descricao " + "ORDER BY s.descricao";

        try (Connection conn = DbConnection.getConnection(); Statement stmt = conn.createStatement(); ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                agendamentos.add(rs.getString("descricao") + ": " + rs.getInt("quantidade") + " agendamento(s)");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return agendamentos;
    }

    public boolean marcarComoRealizado(Timestamp dataHora, String localidadeClinica) {
        String sql = "UPDATE servico SET estado = 'Realizado' WHERE dataHora = ? AND localidadeClinica = ?";
        try (Connection conn = DbConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setTimestamp(1, dataHora);
            ps.setString(2, localidadeClinica);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    private Servico mapResultSetToServico(ResultSet rs) throws SQLException {
        Servico servico = new Servico();
        servico.setDataHora(rs.getTimestamp("dataHora"));
        servico.setLocalidadeClinica(rs.getString("localidadeClinica"));
        servico.setEstado(rs.getString("estado"));
        servico.setDescricao(rs.getString("descricao"));
        servico.setCusto(rs.getFloat("custo"));
        servico.setVeterinarioEscalado(rs.getInt("veterinarioEscalado"));
        servico.setDiaServico(rs.getDate("diaServico"));
        servico.setAvaliacao(rs.getString("avaliacao"));
        servico.setIdAnimal(rs.getInt("idAnimal"));
        return servico;
    }

    public boolean submeterAvaliacao(int idAnimal, Timestamp dataHora, String nota) {
        String sql = "UPDATE servico SET avaliacao = ? WHERE idAnimal = ? AND dataHora = ?";
        try (Connection conn = DbConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, nota);
            ps.setInt(2, idAnimal);
            ps.setTimestamp(3, dataHora);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Servico> getServicosAgendadosPorTutor(int nifTutor) {
        List<Servico> servicos = new ArrayList<>();
        String sql = "SELECT s.* FROM servico s " + "JOIN ficha f ON s.idAnimal = f.idAnimal " + "WHERE f.nifCliente = ? AND s.estado = 'Agendado' " + "ORDER BY s.dataHora";
        try (Connection conn = DbConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, String.valueOf(nifTutor));
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    servicos.add(mapResultSetToServico(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return servicos;
    }

    public boolean rejeitarServico(Timestamp dataHora, String localidadeClinica) {
        String sql = "UPDATE servico SET estado = 'Cancelado' WHERE dataHora = ? AND localidadeClinica = ?";
        try (Connection conn = DbConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setTimestamp(1, dataHora);
            ps.setString(2, localidadeClinica);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public Servico getServico(Timestamp dataHora, String localidadeClinica) {
        String sql = "SELECT * FROM servico WHERE dataHora = ? AND localidadeClinica = ?";
        try (Connection conn = DbConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setTimestamp(1, dataHora);
            ps.setString(2, localidadeClinica);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToServico(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean registrarConsulta(Timestamp dataHora, String localidade, String motivo, String diagnostico, String sintomas, String medicacao, Float temperatura, Float peso, Float freqCardiaca, Float freqRespiratoria) {
        Connection conn = null;
        try {
            conn = DbConnection.getConnection();
            conn.setAutoCommit(false);

            String updateConsulta = "UPDATE consulta SET motivo = ?, diagnostico = ? " + "WHERE dataHora = ? AND localidadeClinica = ?";
            try (PreparedStatement ps = conn.prepareStatement(updateConsulta)) {
                ps.setString(1, motivo);
                ps.setString(2, diagnostico);
                ps.setTimestamp(3, dataHora);
                ps.setString(4, localidade);
                ps.executeUpdate();
            }

            if (sintomas != null && !sintomas.trim().isEmpty()) {
                String[] listaSintomas = sintomas.split(",");
                String insertSintoma = "INSERT INTO sintomas (dataHora, localidadeClinica) VALUES (?, ?, ?)";
                try (PreparedStatement ps = conn.prepareStatement(insertSintoma)) {
                    for (String sintoma : listaSintomas) {
                        ps.setTimestamp(1, dataHora);
                        ps.setString(2, localidade);
                        ps.setString(3, sintoma.trim());
                        ps.executeUpdate();
                    }
                }
            }

            if (medicacao != null && !medicacao.trim().isEmpty()) {
                String[] listaMedicacao = medicacao.split(",");
                String insertMedic = "INSERT INTO medic_prescrit (dataHora, localidadeClinica) VALUES (?, ?, ?)";
                try (PreparedStatement ps = conn.prepareStatement(insertMedic)) {
                    for (String medic : listaMedicacao) {
                        ps.setTimestamp(1, dataHora);
                        ps.setString(2, localidade);
                        ps.setString(3, medic.trim());
                        ps.executeUpdate();
                    }
                }
            }

            if (temperatura != null || peso != null || freqCardiaca != null || freqRespiratoria != null) {
                String insertExame = "INSERT INTO exame_fisico (dataHora, localidadeClinica, temperatura, peso, freqCardiaca, freqRespiratoria) " + "VALUES (?, ?, ?, ?, ?, ?)";
                try (PreparedStatement ps = conn.prepareStatement(insertExame)) {
                    ps.setTimestamp(1, dataHora);
                    ps.setString(2, localidade);
                    ps.setObject(3, temperatura);
                    ps.setObject(4, peso);
                    ps.setObject(5, freqCardiaca);
                    ps.setObject(6, freqRespiratoria);
                    ps.executeUpdate();
                }
            }

            conn.commit();
            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            return false;
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }


    public Servico getServicoPorDataHora(int idAnimal, Timestamp dataHora) {
        String query = "SELECT * FROM servico WHERE idAnimal = ? AND dataHora = ?";

        try (Connection conn = DbConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setInt(1, idAnimal);
            ps.setTimestamp(2, dataHora);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Servico servico = new Servico();
                servico.setDataHora(rs.getTimestamp("dataHora"));
                servico.setLocalidadeClinica(rs.getString("localidadeClinica"));
                servico.setEstado(rs.getString("estado"));
                servico.setDescricao(rs.getString("descricao"));
                servico.setCusto(rs.getFloat("custo"));
                servico.setIdAnimal(rs.getInt("idAnimal"));
                return servico;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }


    public boolean insertServico(Servico servico) {
        String query = "INSERT INTO servico " + "(dataHora, localidadeClinica, estado, descricao, custo, " + "veterinarioEscalado, diaServico, avaliacao, idAnimal) " + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DbConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setTimestamp(1, servico.getDataHora());
            ps.setString(2, servico.getLocalidadeClinica());

            ps.setString(3, servico.getEstado() != null ? servico.getEstado() : "Agendado");
            ps.setString(4, servico.getDescricao());
            ps.setFloat(5, servico.getCusto());
            ps.setInt(6, servico.getVeterinarioEscalado());

            if (servico.getDiaServico() != null) {
                ps.setDate(7, servico.getDiaServico());
            } else {
                ps.setNull(7, Types.DATE);
            }

            ps.setString(8, servico.getAvaliacao());
            ps.setInt(9, servico.getIdAnimal());

            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;

        } catch (SQLException e) {
            System.err.println("❌ Erro ao inserir serviço: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

}
