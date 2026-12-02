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
        <title>Excluir Aluno</title>
    </head>
    <body>
        <h2> Excluir Id - Aluno</h2>
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"
            
            // Entrada, resgate do id pelo formulario
            int id = Integer.parseInt( request.getParameter("id") );

            //Instanci do objeto da DAO
            AlunoDAO alunoDAO = new AlunoDAO();
                
              //verificando e executando o metodo de exclusão
            if (alunoDAO.excluir_aluno(id)== true){
                out.println("<br>Aluno excluído! ");
                out.println("<br>ID: " + id); 
            }else{
                out.println("<br> Aluno não excluído!");
            }
        %>
    </body>
</html>
