<%-- 
    Document   : cursos_alteracao.jsp
    Created on : 21 de nov. de 2026, 10:17:05
    Author     : thalita
--%>

<!--importaçao de arquivos utilitarios-->
<%@page import="model.Cursos"%>
<%@page import="model.DAO.CursosDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        
        <link href="../CSS/global.css" rel="stylesheet" type="text/css"/>
        <link href="../CSS/globalForm.css" rel="stylesheet" type="text/css"/>
        <link href="../CSS/globalConsulta.css" rel="stylesheet" type="text/css"/>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:ital,wght@0,100..900;1,100..900&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200&icon_names=arrow_circle_left" />

        
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Alteração Curso</title>
    </head>
    <body>
        
         <a href="javascript:history.back()" class="btnVoltar"><span class="material-symbols-outlined"> arrow_circle_left </span></a>

        <div class="title">
        <h2>Alterar Cursos</h2>

        <%
            request.setCharacterEncoding("UTF-8");

            // Recuperando o ID enviado pelo formulário
            int id = Integer.parseInt(
                    request.getParameter("id")
            );

            // Convertendo as datas para java.sql.Date
            java.sql.Date data_inicio = java.sql.Date.valueOf(
                    request.getParameter("data_inicio")
            );

            java.sql.Date data_termino = java.sql.Date.valueOf(
                    request.getParameter("data_termino")
            );

            // Criando o objeto Curso com o ID original
            Cursos curso = new Cursos(
                    id,
                    request.getParameter("nome"),
                    Integer.parseInt(request.getParameter("carga_horaria")),
                    data_inicio,
                    data_termino,
                    request.getParameter("nivel_curso"),
                    request.getParameter("descricao"),
                    request.getParameter("status"),
                    Float.parseFloat(request.getParameter("valor_mensalidade")),
                    request.getParameter("area_conhecimento")
            );

            // Executando a alteração
            CursosDAO cursoDAO = new CursosDAO();

            if (cursoDAO.alterar(curso)) {

                out.println("<p>Curso alterado com sucesso!</p></div>");

            } else {

                out.println("<p>Curso NÃO alterado!</p></div>");

            }

            // Exibindo os dados do curso
             out.println("<div class=\"resultado\">"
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

        %>

    </body>
</html>