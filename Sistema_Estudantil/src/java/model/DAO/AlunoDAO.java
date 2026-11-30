package model.DAO;

/**
 * @author Miguel Coutinho
 */
import model.Aluno;
import java.sql.*;
import config.ConectaBanco;
import java.util.List;
import java.util.ArrayList;

public class AlunoDAO {

    public boolean cadastrar(Aluno aluno) throws ClassNotFoundException {

        //Abrindo a conexão e definindo como vazia (por enquanto)
        Connection conexao = null;

        //Bloco try e catch para inserção dos dados
        try {
            conexao = ConectaBanco.conectar();

            // comando sql para inserção na tabela
            String sql = "INSERT INTO aluno ("
                    + "nome_aluno, "
                    + "cpf_aluno, "
                    + "email_aluno, "
                    + "telefone_aluno, "
                    + "sexo_aluno, "
                    + "data_cadastro_aluno, "
                    + "data_nascimento_aluno, "
                    + "endereco_aluno, "
                    + "num_matricula,"
                    + "status"
                    + ") VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

            // Prepara o comando SQL para execução no banco e recuperao a chave id do objeto
            PreparedStatement pstm = conexao.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);

            //definição dos paramestros
            pstm.setString(1, aluno.getNome_aluno());
            pstm.setString(2, aluno.getCpf_aluno());
            pstm.setString(3, aluno.getEmail_aluno());
            pstm.setString(4, aluno.getTelefone_aluno());
            pstm.setString(5, aluno.getSexo_aluno());
            pstm.setDate(6, aluno.getData_cadastro_aluno());
            pstm.setDate(7, aluno.getData_nascimento_aluno());
            pstm.setString(8, aluno.getEndereco_aluno());
            pstm.setString(9, aluno.getNum_matricula());
            pstm.setBoolean(10, aluno.isStatus());

            //executa o comando SQL
            int resultado = pstm.executeUpdate();

            //verifica se um pelo menos registro foi alterado
            if (resultado > 0) {

                // Recupera o id gerado pelo mysql
                ResultSet rs = pstm.getGeneratedKeys();

                // Verifica se existe um resultado e recupera o id
                if (rs.next()) {
                    aluno.setId_aluno(rs.getInt(1));
                }

                rs.close();
                pstm.close();
                return true;
            }
            pstm.close();
            return false;

        } catch (SQLException ex) { //bloco catch para tratamento de erros

            System.out.println("Erro SQL: " + ex.getMessage()); // exibindo. o erro sql

            return false;

        } finally { //bloco finally ocorrendo de forma independente do retorno try, para garantir que  a conexao feche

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