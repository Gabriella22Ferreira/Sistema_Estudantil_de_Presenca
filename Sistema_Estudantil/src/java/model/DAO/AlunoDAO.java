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

    public Aluno consultarNome(String nome) throws ClassNotFoundException {

        Connection conexao = null; //abrindo conexão nula

        try {
            conexao = ConectaBanco.conectar();// abrindo conexão
            String sql = "SELECT * FROM aluno WHERE nome_aluno LIKE ? ORDER BY id_aluno LIMIT 1"; // String de consulta pelo nome

            // Prepara o comando SQL
            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setString(1, "%" + nome + "%");
            ResultSet rs = pstm.executeQuery();  // execução da string

            Aluno aluno = null; //instancia de 1 obj curso

            //recuperando os atributos atráves da consulta, caso tenha tido resultado
            if (rs.next()) {
                aluno = new Aluno();
                aluno.setId_aluno(Integer.parseInt(rs.getString("id_aluno")));
                aluno.setNome_aluno(rs.getString("nome_aluno"));
                aluno.setCpf_aluno(rs.getString("cpf_aluno"));
                aluno.setEmail_aluno(rs.getString("email_aluno"));
                aluno.setTelefone_aluno(rs.getString("telefone_aluno"));
                aluno.setSexo_aluno(rs.getString("sexo_aluno"));
                aluno.setData_cadastro_aluno(rs.getDate("data_cadastro_aluno"));
                aluno.setData_nascimento_aluno(rs.getDate("data_nascimento_aluno"));
                aluno.setEndereco_aluno(rs.getString("endereco_aluno"));
                aluno.setNum_matricula(rs.getString("num_matricula"));
                aluno.setStatus(rs.getBoolean("status"));
            }

            rs.close();
            pstm.close(); //fechando conexão
            return aluno;//retorno de um obj aluno
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return null;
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

    public List<Aluno> consultarGeral() throws ClassNotFoundException {
        List<Aluno> lista_alunos = new ArrayList<>(); // criação de uma array lista, para armazenar a consulta
        Connection conexao = null;
        try {
            conexao = ConectaBanco.conectar();// abrindo a conexão
            String sql = "SELECT * FROM aluno"; // definiçao da string, selecionando todos os registros
            PreparedStatement pstm = conexao.prepareStatement(sql);// Prepara o comando SQL para execução no banco
            ResultSet rs = pstm.executeQuery(); // execução do SELECT

            int nreg = 0; //definindo a variavel contador como zero
            while (rs.next()) { // enquanto estiver resgando registros, acrescentar um objeto na lista
                Aluno aluno = new Aluno();
                aluno.setId_aluno(Integer.parseInt(rs.getString("id_aluno")));
                aluno.setNome_aluno(rs.getString("nome_aluno"));
                aluno.setCpf_aluno(rs.getString("cpf_aluno"));
                aluno.setEmail_aluno(rs.getString("email_aluno"));
                aluno.setTelefone_aluno(rs.getString("telefone_aluno"));
                aluno.setSexo_aluno(rs.getString("sexo_aluno"));
                aluno.setData_cadastro_aluno(rs.getDate("data_cadastro_aluno"));
                aluno.setData_nascimento_aluno(rs.getDate("data_nascimento_aluno"));
                aluno.setEndereco_aluno(rs.getString("endereco_aluno"));
                aluno.setNum_matricula(rs.getString("num_matricula"));
                aluno.setStatus(rs.getBoolean("status"));

                lista_alunos.add(aluno);
                nreg++;
            }
            rs.close();
            pstm.close();//Fechando conexão

            if (nreg == 0) { // caso o resultado seja zero definir como nulo
                return null;
            } else {
                return lista_alunos;
            }
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return null;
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
