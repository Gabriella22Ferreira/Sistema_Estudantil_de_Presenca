<%-- 
    Document   : aluno_cadastro
    Created on : 30 de nov. de 2026, 12:20:06
    Author     : Miguel Coutinho
--%>

<%@page import="model.Aluno"%>
<%@page import="model.DAO.AlunoDAO"%>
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

        
        <title>Cadastro Aluno</title>
    </head>
    <body>
        <a href="javascript:history.back()" class="btnVoltar"><span class="material-symbols-outlined"> arrow_circle_left </span></a>

        
        <div class="title">
         <h2>Cadastro Aluno</h2>

        <%
            request.setCharacterEncoding("UTF-8");

            // Convertendo as datas para java.sql.Date
            java.sql.Date data_cadastro_aluno = java.sql.Date.valueOf(
                    request.getParameter("data_cadastro")
            );

            java.sql.Date data_nascimento_aluno = java.sql.Date.valueOf(
                    request.getParameter("data_nascimento")
            );

            // Criando o objeto Aluno com o ID original
           Aluno aluno = new Aluno(
                    0,
                    request.getParameter("nome"),
                    request.getParameter("cpf"),
                    request.getParameter("email_institucional"),
                    request.getParameter("telefone"),
                    request.getParameter("sexo"),
                    data_cadastro_aluno,
                    data_nascimento_aluno,
                    request.getParameter("endereco"),
                    request.getParameter("num_matricula"),
                    Boolean.parseBoolean(request.getParameter("status"))
            );

            // Executando a alteração
            AlunoDAO alunoDAO = new AlunoDAO();

            if (alunoDAO.cadastrar(aluno)) {

                out.println("<p>Aluno cadastrado com sucesso!</p></div>");

            } else {

                out.println("<p>Aluno não cadastrado!</p></div>");

            }

            // Exibindo os dados do professor
              out.println("<div class=\"resultado\">"
               + "<p><strong>Id:</strong> " + aluno.getId_aluno() + "</p>"
               + "<p><strong>Nome:</strong> " + aluno.getNome_aluno() + "</p>"
               + "<p><strong>CPF:</strong> " + aluno.getCpf_aluno() + "</p>"
               + "<p><strong>E-mail:</strong> " + aluno.getEmail_aluno() + "</p>"
               + "<p><strong>Telefone:</strong> " + aluno.getTelefone_aluno() + "</p>"
               + "<p><strong>Sexo:</strong> " + aluno.getSexo_aluno() + "</p>"
               + "<p><strong>Data de Cadastro:</strong> " + aluno.getData_cadastro_aluno() + "</p>"
               + "<p><strong>Data de Nascimento:</strong> " + aluno.getData_nascimento_aluno() + "</p>"
               + "<p><strong>Endereço:</strong> " + aluno.getEndereco_aluno() + "</p>"
               + "<p><strong>Número da Matrícula:</strong> " + aluno.getNum_matricula() + "</p>"
               + "<p><strong>Status:</strong> " + (aluno.isStatus() ? "Ativo" : "Inativo") + "</p>"
               + "</div>");
        %>    
    </body>
</html>
