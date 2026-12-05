<%-- 
    Document   : aluno_consulta_individual
    Created on : 30 de nov. de 2026, 20:33:53
    Author     : Miguel Coutinho
--%>
<%@page import="model.Aluno"%>
<%@page import="model.DAO.AlunoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        
        <link href="../../CSS/global.css" rel="stylesheet" type="text/css"/>
        <link href="../../CSS/globalForm.css" rel="stylesheet" type="text/css"/>
        <link href="../../CSS/globalConsulta.css" rel="stylesheet" type="text/css"/>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:ital,wght@0,100..900;1,100..900&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200&icon_names=arrow_circle_left" />

        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Consulta Aluno</title>
    </head>
    <body>
        
        <a href="javascript:history.back()" class="btnVoltar"><span class="material-symbols-outlined"> arrow_circle_left </span></a>

        
        <div class="title">
            <h2>Resultado da Consulta Aluno</h2>
        
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"

            // armazenando o nome consultado e resgatado pelo form
            String nome_aluno = request.getParameter("nome_aluno");

            //instância da classe
            AlunoDAO alunoDAO = new AlunoDAO();

            // Instância de um objeto
            Aluno aluno = alunoDAO.consultarNome(nome_aluno);

            if (aluno == null) { // verificando se houve alguma linha de resultado
                out.println("<p>Aluno Não encontrado!</p></div> ");
            } else {
                out.println("<p>Aluno Localizado!</p></div> ");
                
                // Saída , caso tenha resultado
                
                out.println("<div class=\"resultado_aluno\">"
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
               

            }
        %>
    </body>
</html>
