<%-- 
    Document   : cursos_consulta_geral.jsp
    Created on : 22 de nov. de 2026, 12:20:04
    Author     : thalita
--%>
<!--importação de utilitarios-->
<%@page import="model.Cursos"%>
<%@page import="model.DAO.CursosDAO"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>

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
        <title>Consulta Cursos</title>
    </head>
    <body>
        
         <a href="javascript:history.back()" class="btnVoltar"><span class="material-symbols-outlined"> arrow_circle_left </span></a>

        <div class="title">
            <h2>Cursos Cadastrados</h2>
            <%
                request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"            

                //instancia da classe DAO
                CursosDAO cursoDAO = new CursosDAO();

                // Instancia de um array list, como parametro a classe cursos                   
                List<Cursos> lista_cursos = new ArrayList<>();
                // utilizando o metodo de consulta e armazenando em 1 variavel  
                lista_cursos = cursoDAO.consultarGeral();                     

                out.println(" <p>Lista Simples Geral (Registros)</p></div> ");

                
                //inicio da lista
                int nreg=0; // inicialização da variavel  de contagem 
                for(int i=0; i<=lista_cursos.size()-1 ;i++){ // for que percorre por tds os cursos
                    
                    //saida
                    out.println("<br> <p># " + (i+1) + "</p>");
                    
                    out.println("<div class=\"resultado\">"
                    + "<p><strong>Id:</strong> " + lista_cursos.get(i).getId() + "</p>"
                    + "<p><strong>Nome do Curso:</strong> " + lista_cursos.get(i).getNome() + "</p>"
                    + "<p><strong>Carga Horária:</strong> " + lista_cursos.get(i).getCarga_horaria() + "</p>"
                    + "<p><strong>Data de Início:</strong> " + lista_cursos.get(i).getData_inicio() + "</p>"
                    + "<p><strong>Data de Término:</strong> " + lista_cursos.get(i).getData_termino() + "</p>"
                    + "<p><strong>Nível de Formação:</strong> " + lista_cursos.get(i).getNivel_curso() + "</p>"
                    + "<p><strong>Descrição:</strong> " + lista_cursos.get(i).getDescricao() + "</p>"
                    + "<p><strong>Status:</strong> " + lista_cursos.get(i).getStatus() + "</p>"
                    + "<p><strong>Valor da Mensalidade R$:</strong> " + lista_cursos.get(i).getValor_mensalidade() + "</p>"
                    + "<p><strong>Área de Conhecimento:</strong> " + lista_cursos.get(i).getArea_conhecimento() + "</p>"
                    + "</div>");
                     
                    nreg++; // acrescentando no ciclo do contador
                }      
               
                out.println("<br><p class=text> Total de Cursos: " + nreg  + "</p><br><br>");

                //fim da lista
            %>
            
           
    
    </body>
</html>
