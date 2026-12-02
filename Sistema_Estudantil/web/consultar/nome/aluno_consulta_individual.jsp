<%-- 
    Document   : aluno_consulta_individual
    Created on : 30 de nov. de 2026, 20:33:53
    Author     : Miguel Coutinho
--%>
<%@page import="model.Aluno"%>
<%@page import="model.DAO.AlunoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Escola</title>
    </head>
    <body>
        <h2>Resultado da Consulta</h2>
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"

            // armazenando o nome consultado e resgatado pelo form
            String nome_aluno = request.getParameter("nome_aluno");

            //instância da classe
            AlunoDAO alunoDAO = new AlunoDAO();

            // Instância de um objeto
            Aluno aluno = alunoDAO.consultarNome(nome_aluno);

            if (aluno == null) { // verificando se houve alguma linha de resultado
                out.println("<br> <b>Aluno não encontrado!</b> ");
            } else {
                out.println("<br>Aluno Localizado!");
                // Saída , caso tenha resultado
                out.println("<br><br> <b>Id.....:</b> " + aluno.getId_aluno());
                out.println("<br> <b>Nome...:</b> " + aluno.getNome_aluno());
                out.println("<br> <b>CPF...:</b> " + aluno.getCpf_aluno());
                out.println("<br> <b>E-mail...:</b> " + aluno.getEmail_aluno());
                out.println("<br> <b>Telefone...:</b> " + aluno.getTelefone_aluno());
                out.println("<br> <b>Sexo...:</b> " + aluno.getSexo_aluno());
                out.println("<br> <b>Data de Cadastro...:</b> " + aluno.getData_cadastro_aluno());
                out.println("<br> <b>Data de Nascimento...:</b> " + aluno.getData_nascimento_aluno());
                out.println("<br> <b>Endereço...:</b> " + aluno.getEndereco_aluno());
                out.println("<br> <b>Número da Matrícula...:</b> " + aluno.getNum_matricula());
                out.println("<br> <b>Status...:</b> " + aluno.isStatus());

            }
        %>
    </body>
</html>
