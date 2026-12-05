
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
        
        <link href="../../CSS/global.css" rel="stylesheet" type="text/css"/>
        <link href="../../CSS/globalForm.css" rel="stylesheet" type="text/css"/>
        <link href="../../CSS/globalConsulta.css" rel="stylesheet" type="text/css"/>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:ital,wght@0,100..900;1,100..900&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200&icon_names=arrow_circle_left" />

        
        <title>Relatório de Faltas</title>
    </head>
    <body>

        <a href="javascript:history.back()" class="btnVoltar"><span class="material-symbols-outlined"> arrow_circle_left </span></a>

          <div class="title">
            <h2>Relatório de Faltas por Aluno</h2>
          </div>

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

        <div class="table-container">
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
        </div>

        
        <p class=text>Total de Faltas: <%= totalAlunos %></p>

        <%
            // fechando a conn com banco
            rs.close();
            stmt.close();
            con.close();
        %>

    </body>
</html>
