<%-- 
    Document   : aluno_consulta_geral
    Created on : 30 de nov. de 2026, 21:55:18
    Author     : Miguel Coutinho
--%>

<%@page import="model.Aluno"%>
<%@page import="model.DAO.AlunoDAO"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Escola</title>
    </head>
    <body>
        <h2>Alunos Cadastrados</h2>
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"            

            //instancia da classe DAO
            AlunoDAO alunoDAO = new AlunoDAO();

            // Instancia de um array list                 
            List<Aluno> lista_alunos = alunoDAO.consultarGeral();

            out.println("<br> <b>Lista Simples Geral (Registros)</b> ");

            //inicio da lista
            if (lista_alunos == null) {
                out.println("Nenhum aluno encontrado!");
            } else {
                int nreg = 0; // inicialização da variavel  de contagem 
                for (int i = 0; i <= lista_alunos.size() - 1; i++) { // for que percorre por tds os cursos

                    //saida
                    out.println("<br><br> <b>#</b> " + (i + 1));
                    out.println("<br> <b>Identificador.....:</b> " + lista_alunos.get(i).getId_aluno());
                    out.println("<br> <b>Nome do Aluno...:</b> " + lista_alunos.get(i).getNome_aluno());
                    out.println("<br> <b>CPF..:</b> " + lista_alunos.get(i).getCpf_aluno());
                    out.println("<br> <b>E-mail........:</b> " + lista_alunos.get(i).getEmail_aluno());
                    out.println("<br> <b>Telefone........:</b> " + lista_alunos.get(i).getTelefone_aluno());
                    out.println("<br> <b>Sexo........:</b> " + lista_alunos.get(i).getSexo_aluno());
                    out.println("<br> <b>Data do Cadastro........:</b> " + lista_alunos.get(i).getData_cadastro_aluno());
                    out.println("<br> <b>Data de Nascimento........:</b> " + lista_alunos.get(i).getData_nascimento_aluno());
                    out.println("<br> <b>Endereço........:</b> " + lista_alunos.get(i).getEndereco_aluno());
                    out.println("<br> <b>Matrícula........:</b> " + lista_alunos.get(i).getNum_matricula());
                    out.println("<br> <b>Status........:</b> " + (lista_alunos.get(i).isStatus() ? "Ativo" : "Inativo"));

                    nreg++; // acrescentando no ciclo do contador

                    
                }
                out.println("<br><br> <b>Total de Alunos</b>: " + nreg);
            }
            //fim da lista  
        %>
    </body>
</html>
