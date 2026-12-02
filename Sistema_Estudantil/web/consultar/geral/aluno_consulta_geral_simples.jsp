<%-- 
    Document   : aluno_consulta_geral_simples
    Created on : 30 de nov. de 2026, 22:21:12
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
        <h2>Alunos Cadastrados - Simplificado</h2>
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"            

            //instancia da classe DAO
            AlunoDAO alunoDAO = new AlunoDAO();

            // Instancia de um array list, como parametro a classe cursos                 
            List<Aluno> lista_alunos = new ArrayList<>();
            // utilizando o metodo de consulta e armazenando em 1 variavel ;
            lista_alunos = alunoDAO.consultarGeral();
            out.println("<br> <b>Lista Simplificada em Tabela</b> ");
        %>  
        <table>
            <!--            INICIO tabela-->
            <tr>
                <th>Id.</th>
                <th>Nome</th>
                <th>CPF</th>
                <th>E-mail</th>
                <th>Telefone</th>
                <th>Sexo</th>
                <th>Data do Cadastro</th>
                <th>Data de Nascimento</th>
                <th>Endereço</th>
                <th>Número de Matrícula</th>
                <th>Status</th>
            </tr>
            <%
                int nreg = 0;

                if (lista_alunos == null) {
            %>
            <tr>
                <td colspan="11">Nenhum aluno encontrado!</td>
            </tr>
            <%
            } else {
                for (int i = 0; i <= lista_alunos.size() - 1; i++) {
            %>
            <tr>
                <!--            SAIDA-->
                <td><%= lista_alunos.get(i).getId_aluno()%></td>
                <td><%=lista_alunos.get(i).getNome_aluno()%></td>
                <td><%=lista_alunos.get(i).getCpf_aluno()%></td>
                <td><%=lista_alunos.get(i).getEmail_aluno()%></td>
                <td><%=lista_alunos.get(i).getTelefone_aluno()%></td>
                <td><%=lista_alunos.get(i).getSexo_aluno()%></td>
                <td><%=lista_alunos.get(i).getData_cadastro_aluno()%></td>
                <td><%=lista_alunos.get(i).getData_nascimento_aluno()%></td>
                <td><%=lista_alunos.get(i).getEndereco_aluno()%></td>
                <td><%=lista_alunos.get(i).getNum_matricula()%></td>
                <td><%=lista_alunos.get(i).isStatus()%></td>
            </tr>                                                   
            <%
                        nreg++;
                    }
                }
            %>
        </table>

        <%
            out.println(
                    "<br><b>Total de Alunos</b>: " + nreg);
        %>
    </body>
</html>
