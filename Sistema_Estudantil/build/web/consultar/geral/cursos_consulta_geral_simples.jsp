<%-- 
    Document   : cursos_consulta_geral_simples
    Created on : 22 de nov. de 2026, 13:18:45
    Author     : thalita
--%>
<!--importação de utilitarios-->
<%@page import="model.Cursos"%>
<%@page import="model.DAO.CursosDAO"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        
        <link href="../../CSS/global.css" rel="stylesheet" type="text/css"/>
        <link href="../../CSS/globalForm.css" rel="stylesheet" type="text/css"/>
        <link href="../../CSS/globalConsulta.css" rel="stylesheet" type="text/css"/>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:ital,wght@0,100..900;1,100..900&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200&icon_names=arrow_circle_left" />

         <title>Consultas de Curso por Tabela</title>
         
    </head>
    <body>
        
        <a href="javascript:history.back()" class="btnVoltar"><span class="material-symbols-outlined"> arrow_circle_left </span></a>

          <div class="title">
            <h2>Curso Cadastrados - Simplificado</h2>
            
            <%
                request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"            

                //instancia da classe DAO
                CursosDAO cursoDAO = new CursosDAO();

                // Instancia de um array list, como parametro a classe cursos                 
                List<Cursos> lista_cursos = new ArrayList<>();
                // utilizando o metodo de consulta e armazenando em 1 variavel ;
                lista_cursos = cursoDAO.consultarGeral();
                out.println("<br> <p>Lista Simplificada em tabela</p></div> ");
            %>  

            <div class="table-container">
                <table>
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
                for (int i = 0; i <= lista_cursos.size() - 1; i++) { // for que percorre por tds os cursos  
%>    
            <tr>
                <!--            SAIDA-->
                <td><%= lista_cursos.get(i).getId()%></td>
                <td><%=lista_cursos.get(i).getNome()%></td>
                <td><%=lista_cursos.get(i).getCarga_horaria()%></td>
                <td><%=lista_cursos.get(i).getData_inicio()%></td>
                <td><%=lista_cursos.get(i).getData_termino()%></td>
                <td><%=lista_cursos.get(i).getNivel_curso()%></td>
                <td><%=lista_cursos.get(i).getDescricao()%></td>
                <td><%=lista_cursos.get(i).getStatus()%></td>
                <td><%=lista_cursos.get(i).getValor_mensalidade()%></td>
                <td><%=lista_cursos.get(i).getArea_conhecimento()%></td>
            </tr>                                                   
            <%
                    nreg++;// acrescentando no ciclo do contador
                }
                
            %>
        </table>
            </div>
        
        <% out.println("<br><p class=text> Total de Cursos: " + nreg  + "</p>"); %>
        <!--  FIM tabela-->
    </body>
</html>
