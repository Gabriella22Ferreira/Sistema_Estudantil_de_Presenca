package model.DAO;

/*
    autor: Thalita
 */

// importação de arquivos utilitários
import model.ControleFaltas;
import java.sql.*;
import config.ConectaBanco;
import java.util.List;
import java.util.ArrayList;

// classe pública DAO (CRUD) para controle de faltas
public class ControleFaltasDAO {

// Métodos

// método cadastrar
    public boolean cadastrar(ControleFaltas p_falta) throws ClassNotFoundException {

        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();

            // comando SQL para inserção na tabela
            String sql = "INSERT INTO controle_faltas ("
                    + "id_aluno, "
                    + "id_curso, "
                    + "id_professor, "
                    + "data_falta, "
                    + "horario, "
                    + "motivo_falta, "
                    + "justificada, "
                    + "observacao"
                    + ") VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

            // prepara o comando SQL e recupera a chave gerada
            PreparedStatement pstm = conexao.prepareStatement(
                    sql, Statement.RETURN_GENERATED_KEYS
            );

            // definição dos parâmetros
            pstm.setInt(1, p_falta.getId_aluno());
            pstm.setInt(2, p_falta.getId_curso());
            pstm.setInt(3, p_falta.getId_professor());
            pstm.setDate(4, p_falta.getData_falta());
            pstm.setTime(5, p_falta.getHorario());
            pstm.setString(6, p_falta.getMotivo_falta());
            pstm.setBoolean(7, p_falta.isJustificada());
            pstm.setString(8, p_falta.getObservacao());

            // executa o comando SQL
            int resultado = pstm.executeUpdate();

            // verifica se o registro foi inserido
            if (resultado > 0) {

                // recupera o id gerado pelo MySQL
                ResultSet rs = pstm.getGeneratedKeys();

                if (rs.next()) {
                    p_falta.setId_falta(rs.getInt(1));
                }

                rs.close();

                // recupera a data de registro gerada pelo banco
                String sqlData = "SELECT data_registro FROM controle_faltas WHERE id_falta = ?";

                PreparedStatement pstmData = conexao.prepareStatement(sqlData);

                pstmData.setInt(1, p_falta.getId_falta());

                ResultSet rsData = pstmData.executeQuery();

                if (rsData.next()) {
                    p_falta.setData_registro(
                            rsData.getDate("data_registro")
                    );
                }

                rsData.close();
                pstmData.close();
                pstm.close();

                return true;
            }

            pstm.close();
            return false;

        } catch (SQLException ex) {

            System.out.println("Erro SQL: " + ex.getMessage());

            return false;

        } finally {

            try {
                if (conexao != null) {
                    conexao.close();
                }
            } catch (SQLException ex) {
                System.out.println("Erro ao fechar conexão: " + ex.getMessage());
            }
        }
    }

    //////////////////////////////////////

    // método de consulta por id
    public ControleFaltas consultarId(int p_id) throws ClassNotFoundException {

        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();

            String sql = "SELECT * FROM controle_faltas WHERE id_falta = ?";

            PreparedStatement pstm = conexao.prepareStatement(sql);

            pstm.setInt(1, p_id);

            ResultSet rs = pstm.executeQuery();

            ControleFaltas falta = null;

            // verifica se existe registro
            if (rs.next()) {

                falta = new ControleFaltas();

                falta.setId_falta(rs.getInt("id_falta"));
                falta.setId_aluno(rs.getInt("id_aluno"));
                falta.setId_curso(rs.getInt("id_curso"));
                falta.setId_professor(rs.getInt("id_professor"));
                falta.setData_falta(rs.getDate("data_falta"));
                falta.setHorario(rs.getTime("horario"));
                falta.setMotivo_falta(rs.getString("motivo_falta"));
                falta.setJustificada(rs.getBoolean("justificada"));
                falta.setObservacao(rs.getString("observacao"));
                falta.setData_registro(rs.getDate("data_registro"));
            }

            rs.close();
            pstm.close();

            return falta;

        } catch (SQLException ex) {

            System.out.println("Erro - SQL: " + ex.getMessage());

            return null;

        } finally {

            try {
                if (conexao != null) {
                    conexao.close();
                }
            } catch (SQLException ex) {
                System.out.println("Erro ao fechar conexão: " + ex.getMessage());
            }
        }
    }

    //////////////////////////////////////

    // método para excluir uma falta por id
    public boolean excluir(int p_id) throws ClassNotFoundException {

        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();

            String sql = "DELETE FROM controle_faltas WHERE id_falta = ?";

            PreparedStatement pstm = conexao.prepareStatement(sql);

            pstm.setInt(1, p_id);

            int resultado = pstm.executeUpdate();

            pstm.close();

            return resultado > 0;

        } catch (SQLException ex) {

            System.out.println("Erro - SQL: " + ex.getMessage());

            return false;

        } finally {

            try {
                if (conexao != null) {
                    conexao.close();
                }
            } catch (SQLException ex) {
                System.out.println("Erro ao fechar conexão: " + ex.getMessage());
            }
        }
    }

    //////////////////////////////////////

    // método de alteração
    public boolean alterar(ControleFaltas p_falta) throws ClassNotFoundException {

        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();

            String sql = "UPDATE controle_faltas SET "
                    + "id_aluno=?, "
                    + "id_curso=?, "
                    + "id_professor=?, "
                    + "data_falta=?, "
                    + "horario=?, "
                    + "motivo_falta=?, "
                    + "justificada=?, "
                    + "observacao=? "
                    + "WHERE id_falta=?";

            PreparedStatement pstm = conexao.prepareStatement(sql);

            // definição dos parâmetros
            pstm.setInt(1, p_falta.getId_aluno());
            pstm.setInt(2, p_falta.getId_curso());
            pstm.setInt(3, p_falta.getId_professor());
            pstm.setDate(4, p_falta.getData_falta());
            pstm.setTime(5, p_falta.getHorario());
            pstm.setString(6, p_falta.getMotivo_falta());
            pstm.setBoolean(7, p_falta.isJustificada());
            pstm.setString(8, p_falta.getObservacao());

            // identifica qual falta será atualizada
            pstm.setInt(9, p_falta.getId_falta());

            // executa a atualização
            int resultado = pstm.executeUpdate();

            pstm.close();

            return resultado > 0;

        } catch (SQLException ex) {

            System.out.println("Erro - SQL: " + ex.getMessage());

            return false;

        } finally {

            try {
                if (conexao != null) {
                    conexao.close();
                }
            } catch (SQLException ex) {
                System.out.println("Erro ao fechar conexão: " + ex.getMessage());
            }
        }
    }

    //////////////////////////////////////

    // método de consulta de todas as faltas da tabela
    public List<ControleFaltas> consultarGeral() throws ClassNotFoundException {

        List<ControleFaltas> lista_faltas = new ArrayList<>();

        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();

            String sql = "SELECT * FROM controle_faltas";

            PreparedStatement pstm = conexao.prepareStatement(sql);

            ResultSet rs = pstm.executeQuery();

            // percorre todos os registros encontrados
            while (rs.next()) {

                ControleFaltas falta = new ControleFaltas();

                falta.setId_falta(rs.getInt("id_falta"));
                falta.setId_aluno(rs.getInt("id_aluno"));
                falta.setId_curso(rs.getInt("id_curso"));
                falta.setId_professor(rs.getInt("id_professor"));
                falta.setData_falta(rs.getDate("data_falta"));
                falta.setHorario(rs.getTime("horario"));
                falta.setMotivo_falta(rs.getString("motivo_falta"));
                falta.setJustificada(rs.getBoolean("justificada"));
                falta.setObservacao(rs.getString("observacao"));
                falta.setData_registro(rs.getDate("data_registro"));

                lista_faltas.add(falta);
            }

            rs.close();
            pstm.close();

            if (lista_faltas.isEmpty()) {
                return null;
            } else {
                return lista_faltas;
            }

        } catch (SQLException ex) {

            System.out.println("Erro - SQL: " + ex.getMessage());

            return null;

        } finally {

            try {
                if (conexao != null) {
                    conexao.close();
                }
            } catch (SQLException ex) {
                System.out.println("Erro ao fechar conexão: " + ex.getMessage());
            }
        }
    }

}
