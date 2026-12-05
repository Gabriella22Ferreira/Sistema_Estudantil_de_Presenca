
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
        
        <link href="../../CSS/global.css" rel="stylesheet" type="text/css"/>
        <link href="../../CSS/globalForm.css" rel="stylesheet" type="text/css"/>
        <link href="../../CSS/globalConsulta.css" rel="stylesheet" type="text/css"/>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:ital,wght@0,100..900;1,100..900&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200&icon_names=arrow_circle_left" />

        
        <title>Consulta Faltas</title>
    </head>
    <body>

        <a href="javascript:history.back()" class="btnVoltar"><span class="material-symbols-outlined"> arrow_circle_left </span></a>

        <div class="title">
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

                 out.println("<p>Lista Simples Geral (Registros)</p></div> ");


                // percorrendo os registros que existem
                while (rs.next()) {

                    out.println("<br><p># " + (nreg + 1) + "</p>");

                    out.println("<div class=\"resultado\">"
                    + "<p><strong>Identificador da Falta:</strong> " + rs.getInt("id_falta") + "</p>"
                    + "<p><strong>ID do Aluno:</strong> " + rs.getInt("id_aluno") + "</p>"
                    + "<p><strong>Nome do Aluno:</strong> " + rs.getString("nome_aluno") + "</p>"
                    + "<p><strong>ID do Curso:</strong> " + rs.getInt("id_curso") + "</p>"
                    + "<p><strong>Nome do Curso:</strong> " + rs.getString("nome_curso") + "</p>"
                    + "<p><strong>ID do Professor:</strong> " + rs.getInt("id_professor") + "</p>"
                    + "<p><strong>Nome do Professor:</strong> " + rs.getString("nome_professor") + "</p>"
                    + "<p><strong>Data da Falta:</strong> " + rs.getDate("data_falta") + "</p>"
                    + "<p><strong>Horário:</strong> " + rs.getTime("horario") + "</p>"
                    + "<p><strong>Motivo:</strong> " + rs.getString("motivo_falta") + "</p>"
                    + "<p><strong>Justificada:</strong> " + (rs.getBoolean("justificada") ? "Sim" : "Não") + "</p>"
                    + "<p><strong>Observações:</strong> " + rs.getString("observacao") + "</p>"
                    + "<p><strong>Data do Registro:</strong> " + rs.getTimestamp("data_registro") + "</p>"
                    + "</div>");

                    nreg++;
                }

                // Total de registros
                 out.println("<br><p class=text> Total de Faltas: " + nreg  + "</p><br><br>");

            } catch (Exception e) {

                out.println("<br><p>Erro ao consultar as faltas: </p> "
                        + e.getMessage());

            }
        %>

    </body>
</html>
