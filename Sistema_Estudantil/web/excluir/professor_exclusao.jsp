<%-- 
    Document   : professor_exclusao.jsp
    Created on : 28 de nov. de 2026, 13:27:14
    Author     : Gabriella
--%>
<!--importação de utilitarios-->
<%@page import="model.DAO.ProfessorDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Excluir Professor</title>
    </head>
    <body>
        <h2> Excluir Id - Professor</h2>
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"
            
            // Entrada, resgate do id pelo formulario
            int id = Integer.parseInt( request.getParameter("id") );

            //Instanci do objeto da DAO
            ProfessorDAO profDAO = new ProfessorDAO();
                
              //verificando e executando o metodo de exclusão
            if (profDAO.excluir(id)== true){
                out.println("<br>Professor excluído! ");
                out.println(id); 
            }else{
                out.println("<br> Professor Não excluído ");                                
            }
        %>
    </body>
</html>
