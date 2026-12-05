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
        
        <link href="../../CSS/global.css" rel="stylesheet" type="text/css"/>
        <link href="../../CSS/globalForm.css" rel="stylesheet" type="text/css"/>
        <link href="../../CSS/globalConsulta.css" rel="stylesheet" type="text/css"/>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:ital,wght@0,100..900;1,100..900&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200&icon_names=arrow_circle_left" />

         <title>Consultas de Professores por Tabela</title>

        
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
    </head>
    <body>
        
        
         <a href="javascript:history.back()" class="btnVoltar"><span class="material-symbols-outlined"> arrow_circle_left </span></a>

          <div class="title">
            <h2>Professores Cadastrados - Simplificado</h2>
        
            <%
                request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"            

                //instancia da classe DAO
                ProfessorDAO profDAO = new ProfessorDAO();

                // Instancia de um array list, como parametro a classe professor                 
                List<Professor> lista_professores = new ArrayList<>();
                // utilizando o metodo de consulta e armazenando em 1 variavel ;
                lista_professores = profDAO.consultarGeral();
                out.println("<br> <p>Lista Simplificada em tabela </p></div> ");
            %>  
            
        <div class="table-container">
        <table>
            

            <!--            INICIO tabela-->
            <tr>
                <th>Id.</th>
                <th>Nome</th>
                <th>CPF</th>
                <th>E-mail Institucional</th>
                <th>Telefone</th>
                <th>Sexo</th>
                <th>Data de Cadastro</th>
                <th>Data de Nascimento</th>
                <th>Endereço</th>
                <th>Especialidade</th>
                <th>Formação</th>
                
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
                
            %>
        </table>
        </div>
        <% out.println("<br> <p class=text>Total de Professores:  " + nreg + "</p>"); %>
        <!--  FIM tabela-->
        
    </body>
</html>
