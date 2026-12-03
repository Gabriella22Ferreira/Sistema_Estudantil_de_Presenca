
<%-- 
    Document   : controle_faltas_relatorio.jsp
    Created on : 03 de dez. de 2026
    Author     : thalita
--%>

<!-- importação de arquivos utilitários -->
<%@page import="java.sql.*"%>
<%@page import="config.ConectaBanco"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Relatório de Faltas</title>
    </head>
    <body>

        <h2>Relatório de Faltas por Aluno</h2>

        <%
            // conectando com o banco de dados
            Connection con = ConectaBanco.conectar();

            // buscando os alunos e contando  faltas por curso
            String sql = "SELECT "
                    + "a.id_aluno, "
                    + "a.nome_aluno, "
                    + "c.nome AS nome_curso, "
                    + "COUNT(f.id_falta) AS quantidade_faltas "
                    + "FROM aluno a "
                    + "LEFT JOIN controle_faltas f ON a.id_aluno = f.id_aluno "
                    + "LEFT JOIN cursos c ON f.id_curso = c.id "
                    + "GROUP BY a.id_aluno, a.nome_aluno, c.id, c.nome "
                    + "ORDER BY a.nome_aluno";

            PreparedStatement stmt = con.prepareStatement(sql);
            ResultSet rs = stmt.executeQuery();

            int totalAlunos = 0;

        %>

        <table border="1">
            <tr>
                <th>ID Aluno</th>
                <th>Nome do Aluno</th>
                <th>Curso</th>
                <th>Quantidade de Faltas</th>
            </tr>

            <%
                // percorrendo os resultados da consulta
                while (rs.next()) {

                    totalAlunos++;

                    String nomeCurso = rs.getString("nome_curso");

                    // verificando se o aluno possui faltas 
                    if (nomeCurso == null) {
                        nomeCurso = "Sem faltas registradas";
                    }
            %>

            <tr>
                <td><%= rs.getInt("id_aluno") %></td>
                <td><%= rs.getString("nome_aluno") %></td>
                <td><%= nomeCurso %></td>
                <td><%= rs.getInt("quantidade_faltas") %></td>
            </tr>

            <%
                }
            %>

        </table>

        <br><br>
        <b>Total de registros:</b> <%= totalAlunos %>

        <%
            // fechando a conn com banco
            rs.close();
            stmt.close();
            con.close();
        %>

    </body>
</html>
