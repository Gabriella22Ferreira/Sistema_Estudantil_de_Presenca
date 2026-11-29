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
        <title>Alteração de dado do Professor</title>
    </head>
    <body>

        <h2>Alteração de dado do Professor</h2>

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

                out.println("<br><b>Dados do Professor alterado com sucesso!</b>");

            } else {

                out.println("<br><b>Dados do Professor NÃO alterado!</b>");

            }

             // Exibindo os dados do professor
            out.println("<br><b>Identificador:</b> " +prof.getId());
            out.println("<br><b>Nome Completo:</b> " + prof.getNome());
            out.println("<br><b>CPF:</b> " + prof.getCpf());
            out.println("<br><b>E-mail Institucional:</b> " + prof.getEmail_Institucional());
            out.println("<br><b>Telefone:</b> " + prof.getTelefone());
            out.println("<br><b>Sexo:</b> " + prof.getSexo());
            out.println("<br><b>Data de Cadastro:</b> " + prof.getData_Cadastro());
            out.println("<br><b>Data de Nascimento:</b> " + prof.getData_Nascimento());
            out.println("<br><b>Endereço:</b> " +prof.getEndereco());
            out.println("<br><b>Especialidade:</b> " + prof.getEspecialidade());
            out.println("<br><b>Formação:</b> " + prof.getFormacao());


        %>

    </body>
</html>