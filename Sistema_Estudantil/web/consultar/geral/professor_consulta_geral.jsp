<%-- 
    
    Created on : 2 de dez. de 2026, 12:20:04
    Author     : Gabriella
--%>
<!--importação de utilitarios-->
<%@page import="model.Professor"%>
<%@page import="model.DAO.ProfessorDAO"%>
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

        <title>Professor Consulta</title>
    </head>
    <body>
        
         <a href="javascript:history.back()" class="btnVoltar"><span class="material-symbols-outlined"> arrow_circle_left </span></a>

        <div class="title">
            <h2>Professores Cadastrados</h2>
            <%
                request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"            

                //instancia da classe DAO
                ProfessorDAO profDAO = new ProfessorDAO();

                // Instancia de um array list, como parametro a classe professores               
                List<Professor> lista_professores = new ArrayList<>();
                // utilizando o metodo de consulta e armazenando em 1 variavel  
                lista_professores = profDAO.consultarGeral();                     

                out.println("<p>Lista Simples Geral (Registros)</p></div> ");

                
                //inicio da lista
                int nreg=0; // inicialização da variavel  de contagem 
                for(int i=0; i<=lista_professores.size()-1 ;i++){ // for que percorre por tds os professores
                    
                    //saida
                    out.println("<br> <p># " + (i+1) + "</p>");
                    
                    out.println("<div class=\"resultado\">"
                    + "<p><strong>Id:</strong> " + lista_professores.get(i).getId() + "</p>"
                    + "<p><strong>Nome Completo:</strong> " + lista_professores.get(i).getNome() + "</p>"
                    + "<p><strong>CPF:</strong> " + lista_professores.get(i).getCpf() + "</p>"
                    + "<p><strong>E-mail Institucional:</strong> " + lista_professores.get(i).getEmail_Institucional() + "</p>"
                    + "<p><strong>Telefone:</strong> " + lista_professores.get(i).getTelefone() + "</p>"
                    + "<p><strong>Sexo:</strong> " + lista_professores.get(i).getSexo() + "</p>"
                    + "<p><strong>Data de Cadastro:</strong> " + lista_professores.get(i).getData_Cadastro() + "</p>"
                    + "<p><strong>Data de Nascimento:</strong> " + lista_professores.get(i).getData_Nascimento() + "</p>"
                    + "<p><strong>Endereço:</strong> " + lista_professores.get(i).getEndereco() + "</p>"
                    + "<p><strong>Especialidade:</strong> " + lista_professores.get(i).getEspecialidade() + "</p>"
                    + "<p><strong>Formação:</strong> " + lista_professores.get(i).getFormacao() + "</p>"
                    + "</div>");
                   
                     
                    nreg++; // acrescentando no ciclo do contador
                }      
               out.println("<br><p class=text> Total de Professores: " + nreg  + "</p><br><br>");

                //fim da lista
            %>
    
    </body>
</html>
