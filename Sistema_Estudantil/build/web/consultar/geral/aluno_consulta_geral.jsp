<%-- 
    Document   : aluno_consulta_geral
    Created on : 30 de nov. de 2026, 21:55:18
    Author     : Miguel Coutinho
--%>

<%@page import="model.Aluno"%>
<%@page import="model.DAO.AlunoDAO"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>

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

        <title>Aluno Consulta</title>
    </head>
    <body>
        <a href="javascript:history.back()" class="btnVoltar"><span class="material-symbols-outlined"> arrow_circle_left </span></a>

        <div class="title">
        <h2>Alunos Cadastrados</h2>
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"            

            //instancia da classe DAO
            AlunoDAO alunoDAO = new AlunoDAO();

            // Instancia de um array list                 
            List<Aluno> lista_alunos = alunoDAO.consultarGeral();

            out.println("<p>Lista Simples Geral (Registros)</p></div> ");
            
                int nreg = 0; // inicialização da variavel  de contagem 
                for (int i = 0; i <= lista_alunos.size() - 1; i++) { // for que percorre por tds os alunos

                    //saida
                   out.println("<br> <p># " + (i+1) + "</p>");
                   out.println("<div class=\"resultado\">"
                    + "<p><strong>Identificador:</strong> " + lista_alunos.get(i).getId_aluno() + "</p>"
                    + "<p><strong>Nome do Aluno:</strong> " + lista_alunos.get(i).getNome_aluno() + "</p>"
                    + "<p><strong>CPF:</strong> " + lista_alunos.get(i).getCpf_aluno() + "</p>"
                    + "<p><strong>E-mail:</strong> " + lista_alunos.get(i).getEmail_aluno() + "</p>"
                    + "<p><strong>Telefone:</strong> " + lista_alunos.get(i).getTelefone_aluno() + "</p>"
                    + "<p><strong>Sexo:</strong> " + lista_alunos.get(i).getSexo_aluno() + "</p>"
                    + "<p><strong>Data do Cadastro:</strong> " + lista_alunos.get(i).getData_cadastro_aluno() + "</p>"
                    + "<p><strong>Data de Nascimento:</strong> " + lista_alunos.get(i).getData_nascimento_aluno() + "</p>"
                    + "<p><strong>Endereço:</strong> " + lista_alunos.get(i).getEndereco_aluno() + "</p>"
                    + "<p><strong>Matrícula:</strong> " + lista_alunos.get(i).getNum_matricula() + "</p>"
                    + "<p><strong>Status:</strong> " + (lista_alunos.get(i).isStatus() ? "Ativo" : "Inativo") + "</p>"
                    + "</div>");

                    nreg++; // acrescentando no ciclo do contador

                    
                }
               
                    out.println("<br><p class=text> Total de Alunos: " + nreg  + "</p><br><br>");

            
            
            //fim da lista  
        %>
    </body>
</html>
