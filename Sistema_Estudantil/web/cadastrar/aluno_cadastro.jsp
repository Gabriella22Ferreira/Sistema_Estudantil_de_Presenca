<%-- 
    Document   : aluno_cadastro
    Created on : 30 de nov. de 2026, 12:20:06
    Author     : Miguel Coutinho
--%>

<%@page import="model.Aluno"%>
<%@page import="model.DAO.AlunoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Cadastro Aluno</title>
    </head>
    <body>
         <h2>Cadastro Aluno</h2>

        <%
            request.setCharacterEncoding("UTF-8");

            // Convertendo as datas para java.sql.Date
            java.sql.Date data_cadastro_aluno = java.sql.Date.valueOf(
                    request.getParameter("data_cadastro")
            );

            java.sql.Date data_nascimento_aluno = java.sql.Date.valueOf(
                    request.getParameter("data_nascimento")
            );

            // Criando o objeto Aluno com o ID original
           Aluno aluno = new Aluno(
                    0,
                    request.getParameter("nome"),
                    request.getParameter("cpf"),
                    request.getParameter("email_institucional"),
                    request.getParameter("telefone"),
                    request.getParameter("sexo"),
                    data_cadastro_aluno,
                    data_nascimento_aluno,
                    request.getParameter("endereco"),
                    request.getParameter("num_matricula"),
                    Boolean.parseBoolean(request.getParameter("status"))
            );

            // Executando a alteração
            AlunoDAO alunoDAO = new AlunoDAO();

            if (alunoDAO.cadastrar(aluno)) {

                out.println("<br><b>Aluno cadastrado com sucesso!</b>");

            } else {

                out.println("<br><b>Aluno não cadastrado!</b>");

            }

            // Exibindo os dados do professor
            out.println("<br><b>Identificador:</b> " +aluno.getId_aluno());
            out.println("<br><b>Nome Completo:</b> " + aluno.getNome_aluno());
            out.println("<br><b>CPF:</b> " + aluno.getCpf_aluno());
            out.println("<br><b>E-mail Institucional:</b> " + aluno.getEmail_aluno());
            out.println("<br><b>Telefone:</b> " + aluno.getTelefone_aluno());
            out.println("<br><b>Sexo:</b> " + aluno.getSexo_aluno());
            out.println("<br><b>Data de Cadastro:</b> " + aluno.getData_cadastro_aluno());
            out.println("<br><b>Data de Nascimento:</b> " + aluno.getData_nascimento_aluno());
            out.println("<br><b>Endereço:</b> " +aluno.getEndereco_aluno());
            out.println("<br><b>Número da Matrícula:</b> " + aluno.getNum_matricula());
            out.println("<br><b>Status:</b> " + (aluno.isStatus() ? "Ativo" : "Inativo"));

        %>    
    </body>
</html>
