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
        <title>Excluir Falta</title>
    </head>
    <body>
        <h2> Excluir Id - Professor</h2>
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"
            
            // Entrada, resgate do id pelo formulario
            int id = Integer.parseInt( request.getParameter("id") );

            //Instanci do objeto da DAO
           ControleFaltasDAO faltaDAO = new ControleFaltasDAO();
                
              //verificando e executando o metodo de exclusão
            if (faltaDAO.excluir(id)== true){
                out.println("<br>Falta excluída! ");
                out.println(id); 
            }else{
                out.println("<br> Falta Não excluída ");                                
            }
        %>
    </body>
</html>
