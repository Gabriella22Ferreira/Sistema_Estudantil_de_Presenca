<%-- 
    Document   : professor_consultar.jsp
    Created on : 2 de dez. de 2026, 16:06:45
    Author     : Gabriella
--%>
<!--importação de utilitarios-->
<%@page import="model.Professor"%>
<%@page import="model.DAO.ProfessorDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Professor Consulta</title>
    </head>
    <body>
        <h2>Resultado da consulta</h2>
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"

            // armazenando o nome consultado e resgatado pelo form
            String nome = request.getParameter("curso_nome");

            //instancia da classe DAO
            ProfessorDAO profDAO = new ProfessorDAO();

            // Instancia de um obj curso e a chamada do metodo consultar pelo nome
            Professor prof = profDAO.consultarNome(nome);

            if (prof.getId() == 0) { // verificando se houve alguma linha de resultado
                out.println("<br> <b>Professor Não encontrado</b> ");
            } else {
                out.println("<br>Professor Localizado ");
                // Saída , caso tenha resultado
                ;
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

            }
        %>
    </body>
</html>
