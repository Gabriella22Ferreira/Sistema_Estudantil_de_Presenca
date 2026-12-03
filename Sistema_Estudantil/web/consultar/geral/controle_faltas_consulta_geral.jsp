
<%-- 
    Document   : controle_faltas_consulta_geral.jsp
    Created on : 03 de dez. de 2026
    Author     : thalita
--%>

<!-- importação de utilitários -->
<%@page import="java.sql.*"%>
<%@page import="config.ConectaBanco"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Escola</title>
    </head>
    <body>

        <h2>Faltas Cadastradas</h2>

        <%
            request.setCharacterEncoding("UTF-8");

            // consulta geral das faltas com os nomes relacionados
            String sql = "SELECT "
                    + "f.id_falta, "
                    + "f.id_aluno, "
                    + "a.nome_aluno, "
                    + "f.id_curso, "
                    + "c.nome AS nome_curso, "
                    + "f.id_professor, "
                    + "p.nome AS nome_professor, "
                    + "f.data_falta, "
                    + "f.horario, "
                    + "f.motivo_falta, "
                    + "f.justificada, "
                    + "f.observacao, "
                    + "f.data_registro "
                    + "FROM controle_faltas f "
                    + "INNER JOIN aluno a ON f.id_aluno = a.id_aluno "
                    + "INNER JOIN cursos c ON f.id_curso = c.id "
                    + "INNER JOIN professor p ON f.id_professor = p.id "
                    + "ORDER BY f.data_falta DESC";

            // contador definido
            int nreg = 0;

            // conn com o banco 
            try (Connection con = ConectaBanco.conectar();
                 PreparedStatement ps = con.prepareStatement(sql);
                 ResultSet rs = ps.executeQuery()) {

                out.println("<br><b>Lista Geral de Faltas (Registros)</b>");

                // percorrendo os registros que existem
                while (rs.next()) {

                    out.println("<br><br><b>#</b> " + (nreg + 1));

                    out.println("<br><b>Identificador da Falta:</b> "
                            + rs.getInt("id_falta"));

                    out.println("<br><b>ID do Aluno:</b> "
                            + rs.getInt("id_aluno"));

                    out.println("<br><b>Nome do Aluno:</b> "
                            + rs.getString("nome_aluno"));

                    out.println("<br><b>ID do Curso:</b> "
                            + rs.getInt("id_curso"));

                    out.println("<br><b>Nome do Curso:</b> "
                            + rs.getString("nome_curso"));

                    out.println("<br><b>ID do Professor:</b> "
                            + rs.getInt("id_professor"));

                    out.println("<br><b>Nome do Professor:</b> "
                            + rs.getString("nome_professor"));

                    out.println("<br><b>Data da Falta:</b> "
                            + rs.getDate("data_falta"));

                    out.println("<br><b>Horário:</b> "
                            + rs.getTime("horario"));

                    out.println("<br><b>Motivo:</b> "
                            + rs.getString("motivo_falta"));

                    out.println("<br><b>Justificada:</b> "
                            + (rs.getBoolean("justificada") ? "Sim" : "Não"));

                    out.println("<br><b>Observações:</b> "
                            + rs.getString("observacao"));

                    out.println("<br><b>Data do Registro:</b> "
                            + rs.getTimestamp("data_registro"));

                    nreg++;
                }

                // Total de registros
                out.println("<br><br><b>Total de Faltas:</b> " + nreg);

            } catch (Exception e) {

                out.println("<br><b>Erro ao consultar as faltas:</b> "
                        + e.getMessage());

            }
        %>

    </body>
</html>
