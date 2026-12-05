
<%-- 
    Document   : controle_faltas_form.jsp
    Author     : thalita
--%>
<%@page import="java.sql.*"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="config.ConectaBanco"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    request.setCharacterEncoding("UTF-8");

    // lista para armazenar os dados do banco ...cada tabela
    List<String[]> alunos = new ArrayList<>();
    List<String[]> cursos = new ArrayList<>();
    List<String[]> professores = new ArrayList<>();

    try (Connection con = ConectaBanco.conectar()) {

        // consulta alunos
        String sqlAluno = "SELECT id_aluno, nome_aluno FROM aluno ORDER BY nome_aluno";

        try (PreparedStatement ps = con.prepareStatement(sqlAluno);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                alunos.add(new String[]{
                    rs.getString("id_aluno"),
                    rs.getString("nome_aluno")
                });
            }
        }

        // consulta cursos
        String sqlCurso = "SELECT id, nome FROM cursos ORDER BY nome";

        try (PreparedStatement ps = con.prepareStatement(sqlCurso);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                cursos.add(new String[]{
                    rs.getString("id"),
                    rs.getString("nome")
                });
            }
        }

        // consulta professores
        String sqlProfessor = "SELECT id, nome FROM professor ORDER BY nome";

        try (PreparedStatement ps = con.prepareStatement(sqlProfessor);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                professores.add(new String[]{
                    rs.getString("id"),
                    rs.getString("nome")
                });
            }
        }

    } catch (Exception e) {
        out.println("<p>Erro ao consultar os dados: " + e.getMessage() + "</p>");
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <title>Cadastro de Faltas</title>
        <meta charset="UTF-8">

        <link href="../CSS/global.css" rel="stylesheet" type="text/css"/>
        <link href="../CSS/globalForm.css" rel="stylesheet" type="text/css"/>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:ital,wght@0,100..900;1,100..900&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200&icon_names=arrow_circle_left" />

        

        <meta name="viewport" content="width=device-width, initial-scale=1.0">
    </head>

    <body>

           <a href="javascript:history.back()" class="btnVoltar"><span class="material-symbols-outlined"> arrow_circle_left </span></a>

         
        <h2>Cadastro de Faltas</h2>

        <form method="post" action="controle_faltas_cadastro.jsp">

            <div class="campo">
                <label>Aluno: *</label>

                <select name="id_aluno" required>
                    <option value="">Selecione um aluno</option>

                    <% for (String[] aluno : alunos) { %>
                        <option value="<%= aluno[0] %>">
                            <%= aluno[1] %>
                        </option>
                    <% } %>
                </select>
            </div>

            <div class="campo">
                <label>Curso: *</label>

                <select name="id_curso" required>
                    <option value="">Selecione um curso</option>

                    <% for (String[] curso : cursos) { %>
                        <option value="<%= curso[0] %>">
                            <%= curso[1] %>
                        </option>
                    <% } %>
                </select>
            </div>

            <div class="campo">
                <label>Professor: *</label>

                <select name="id_professor" required>
                    <option value="">Selecione um professor</option>

                    <% for (String[] professor : professores) { %>
                        <option value="<%= professor[0] %>">
                            <%= professor[1] %>
                        </option>
                    <% } %>
                </select>
            </div>

            <div class="campo">
                <label>Data da Falta: *</label>
                <input type="date" name="data_falta" required>
            </div>

            <div class="campo">
                <label>Horário da Falta: *</label>
                <input type="time" name="horario" required>
            </div>

            <div class="campo">
                <label>Motivo da Falta:</label>
                <input type="text" name="motivo_falta"
                       maxlength="200"
                       placeholder="Ex: Consulta médica">
            </div>

            <div class="campo">
                <label>Falta Justificada? *</label>

                <select name="justificada" required>
                    <option value="0">Não</option>
                    <option value="1">Sim</option>
                </select>
            </div>

            <div class="campo">
                <label>Observações:</label>
                <textarea name="observacao"
                          placeholder="Informações adicionais..."
                          rows="4" cols="30"></textarea>
            </div>

            <div class="btns">
                <input type="submit" value="Cadastrar">
                <input type="reset" value="Limpar">
            </div>

        </form>

    </body>
</html>
