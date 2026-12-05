<%-- 
    Document   : falta_exclusao.jsp
    Created on : 03 de dez. de 2026, 10:45:21
    Author     : Thalita
--%>
<!--importação de utilitarios-->
<%@page import="model.DAO.ControleFaltasDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        
        <link href="../CSS/global.css" rel="stylesheet" type="text/css"/>
        <link href="../CSS/globalForm.css" rel="stylesheet" type="text/css"/>
        <link href="../CSS/estiloAlterarEExcluir.css" rel="stylesheet" type="text/css"/>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:ital,wght@0,100..900;1,100..900&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200&icon_names=arrow_circle_left" />

        <title>Excluir Falta</title>
    </head>
    <body>
        
        <a href="javascript:history.back()" class="btnVoltar"><span class="material-symbols-outlined"> arrow_circle_left </span></a>

         
         <div class="title">
            <h2> Excluir Id - Professor</h2>
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"
            
            // Entrada, resgate do id pelo formulario
            int id = Integer.parseInt( request.getParameter("id") );

            //Instanci do objeto da DAO
           ControleFaltasDAO faltaDAO = new ControleFaltasDAO();
                
              //verificando e executando o metodo de exclusão
            if (faltaDAO.excluir(id)== true){
                out.println("<p>Falta excluída!</p></div> ");
               
            }else{
                out.println("<p> Falta Não excluída! </p></div>");                                
            }
        %>
    </body>
</html>
