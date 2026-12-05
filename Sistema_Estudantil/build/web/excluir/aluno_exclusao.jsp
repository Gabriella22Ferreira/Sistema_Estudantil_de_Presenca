<%-- 
    Document   : aluno_exclusao
    Created on : 2 de dez. de 2026, 16:17:16
    Author     : Miguel Coutinho
--%>
<!--importação de utilitarios-->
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

        
        <title>Excluir Aluno</title>
    </head>
    <body>
        
        <a href="javascript:history.back()" class="btnVoltar"><span class="material-symbols-outlined"> arrow_circle_left </span></a>

        <div class="title">
        <h2> Excluir Id - Aluno</h2>
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"
            
            // Entrada, resgate do id pelo formulario
            int id = Integer.parseInt( request.getParameter("id") );

            //Instanci do objeto da DAO
            AlunoDAO alunoDAO = new AlunoDAO();
                
              //verificando e executando o metodo de exclusão
            if (alunoDAO.excluir_aluno(id)== true){
                out.println("<p>Aluno excluído!</p></div> ");
               
            }else{
                out.println("<p> Aluno não excluído!</p></div>");
            }
        %>
    </body>
</html>
