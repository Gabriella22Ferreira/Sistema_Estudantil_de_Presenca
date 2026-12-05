<!--
    Document   : professor_alterarcao.jsp
    Created on : 28 de nov. de 2026, 13:27:14
    Author     : Gabriella
-->

<!--importaçao de arquivos utilitarios-->
<%@page import="model.Professor"%>
<%@page import="model.DAO.ProfessorDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        
         <link href="../CSS/global.css" rel="stylesheet" type="text/css"/>
        <link href="../CSS/globalForm.css" rel="stylesheet" type="text/css"/>
        <link href="../CSS/globalConsulta.css" rel="stylesheet" type="text/css"/>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:ital,wght@0,100..900;1,100..900&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200&icon_names=arrow_circle_left" />

        
        <title>Alterar Professor</title>
    </head>
    <body>
        <a href="javascript:history.back()" class="btnVoltar"><span class="material-symbols-outlined"> arrow_circle_left </span></a>

        <div class="title">

        <h2>Alterar Professor</h2>

        <%
            request.setCharacterEncoding("UTF-8");

            // Recuperando o ID enviado pelo formulário
            int id = Integer.parseInt(
                    request.getParameter("id")
            );

            // Convertendo as datas para java.sql.Date
            java.sql.Date data_Cadastro = java.sql.Date.valueOf(
                    request.getParameter("data_Cadastro")
            );

            java.sql.Date data_Nascimento = java.sql.Date.valueOf(
                    request.getParameter("data_Nascimento")
            );

            // Criando o objeto Curso com o ID original
            Professor prof = new Professor(
                    id,
                    request.getParameter("nome"),
                    request.getParameter("cpf"),
                    request.getParameter("email_Institucional"),
                    request.getParameter("telefone"),
                    request.getParameter("sexo"),
                    data_Cadastro,
                    data_Nascimento,
                    request.getParameter("endereco"),
                    request.getParameter("especialidade"),
                    request.getParameter("formacao")
            );

            // Executando a alteração
            ProfessorDAO profDAO = new ProfessorDAO();

            if (profDAO.alterar(prof)) {

                out.println("<p>Dados do Professor alterado com sucesso!</p></div>");

            } else {

                out.println("<p>Dados do Professor NÃO alterado!</p></div>");

            }

             // Exibindo os dados do professor
             out.println("<div class=\"resultado\">"
                        + "<p><strong>Identificador:</strong> " + prof.getId() + "</p>"
                        + "<p><strong>Nome Completo:</strong> " + prof.getNome() + "</p>"
                        + "<p><strong>CPF:</strong> " + prof.getCpf() + "</p>"
                        + "<p><strong>E-mail Institucional:</strong> " + prof.getEmail_Institucional() + "</p>"
                        + "<p><strong>Telefone:</strong> " + prof.getTelefone() + "</p>"
                        + "<p><strong>Sexo:</strong> " + prof.getSexo() + "</p>"
                        + "<p><strong>Data de Cadastro:</strong> " + prof.getData_Cadastro() + "</p>"
                        + "<p><strong>Data de Nascimento:</strong> " + prof.getData_Nascimento() + "</p>"
                        + "<p><strong>Endereço:</strong> " + prof.getEndereco() + "</p>"
                        + "<p><strong>Especialidade:</strong> " + prof.getEspecialidade() + "</p>"
                        + "<p><strong>Formação:</strong> " + prof.getFormacao() + "</p>"
                        + "</div>");


        %>

    </body>
</html>