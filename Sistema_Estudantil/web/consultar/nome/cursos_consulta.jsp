<%-- 
    Document   : curso_consultar.jsp
    Created on : 21 de nov. de 2026, 16:06:45
    Author     : thalita
--%>
<!--importação de utilitarios-->
<%@page import="model.Cursos"%>
<%@page import="model.DAO.CursosDAO"%>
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
        <title>Consulta Curso</title>
    </head>
    <body>
          <a href="javascript:history.back()" class="btnVoltar"><span class="material-symbols-outlined"> arrow_circle_left </span></a>

        
        <div class="title">
            <h2>Resultado da Consulta Aluno</h2>
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"

            // armazenando o nome consultado e resgatado pelo form
            String nome = request.getParameter("curso_nome");

            //instancia da classe DAO
            CursosDAO cursoDAO = new CursosDAO();

            // Instancia de um obj curso e a chamada do metodo consultar pelo nome
            Cursos curso = cursoDAO.consultarNome(nome);

            if (curso.getId() == 0) { // verificando se houve alguma linha de resultado
                 out.println("<p>Curso Não encontrado!</p></div> ");
            } else {
                out.println("<p>Curso Localizado!</p></div> ");
                // Saída , caso tenha resultado
     
                out.println("<div class=\"resultado_curso\">"
                + "<p><strong>Id:</strong> " + curso.getId() + "</p>"
                + "<p><strong>Nome do Curso:</strong> " + curso.getNome() + "</p>"
                + "<p><strong>Carga Horária:</strong> " + curso.getCarga_horaria() + "</p>"
                + "<p><strong>Data de Início:</strong> " + curso.getData_inicio() + "</p>"
                + "<p><strong>Data de Término:</strong> " + curso.getData_termino() + "</p>"
                + "<p><strong>Nível de Formação:</strong> " + curso.getNivel_curso() + "</p>"
                + "<p><strong>Descrição:</strong> " + curso.getDescricao() + "</p>"
                + "<p><strong>Status:</strong> " + curso.getStatus() + "</p>"
                + "<p><strong>Valor da Mensalidade R$:</strong> " + curso.getValor_mensalidade() + "</p>"
                + "<p><strong>Área de Conhecimento:</strong> " + curso.getArea_conhecimento() + "</p>"
                + "</div>");

            }
        %>
    </body>
</html>
