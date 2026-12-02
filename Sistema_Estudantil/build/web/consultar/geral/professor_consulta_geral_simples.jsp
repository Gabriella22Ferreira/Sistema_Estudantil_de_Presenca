<%-- 
    Document   : cursos_consulta_geral_simples
    Created on : 22 de nov. de 2026, 13:18:45
    Author     : thalita
--%>
<!--importação de utilitarios-->
<%@page import="model.Professor"%>
<%@page import="model.DAO.ProfessorDAO"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Professor Consulta</title>
    </head>
    <body>
        <h2>Professores Cadastrados - Simplificado</h2>
        <table>
            <%
                request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"            

                //instancia da classe DAO
                ProfessorDAO profDAO = new ProfessorDAO();

                // Instancia de um array list, como parametro a classe professor                 
                List<Professor> lista_professores = new ArrayList<>();
                // utilizando o metodo de consulta e armazenando em 1 variavel ;
                lista_professores = profDAO.consultarGeral();
                out.println("<br> <b>Lista Simplificada em tabela</b> ");
            %>  

            <!--            INICIO tabela-->
            <tr>
                <th>Id.</th>
                <th>Nome</th>
                <th>Carga horária</th>
                <th>Data Inicio</th>
                <th>Data Termino</th>
                <th>Nivel de formação</th>
                <th>Descrição</th>
                <th>Status</th>
                <th>Valor da Mensalidade (R$)</th>
                <th>Area de conhecimento</th>
            </tr>
            <%
                int nreg = 0; // inicialização da variavel  de contagem 
                for (int i = 0; i <= lista_professores.size() - 1; i++) { // for que percorre por tds os professores 
%>    
            <tr>
                <!--            SAIDA-->
                <td><%= lista_professores.get(i).getId()%></td>
                <td><%=lista_professores.get(i).getNome()%></td>
                <td><%=lista_professores.get(i).getCpf()%></td>
                <td><%=lista_professores.get(i).getEmail_Institucional()%></td>
                <td><%=lista_professores.get(i).getTelefone()%></td>
                <td><%=lista_professores.get(i).getSexo()%></td>
                <td><%=lista_professores.get(i).getData_Cadastro()%></td>
                <td><%=lista_professores.get(i).getData_Nascimento()%></td>
                <td><%=lista_professores.get(i).getEndereco()%></td>
                <td><%=lista_professores.get(i).getEspecialidade()%></td>
                <td><%=lista_professores.get(i).getFormacao()%></td>
            </tr>                                                   
            <%
                    nreg++;// acrescentando no ciclo do contador
                }
                out.println("<br><br> <b>Total de Cursos</b>: " + nreg);
            %>
        </table>
        <!--  FIM tabela-->
    </body>
</html>
