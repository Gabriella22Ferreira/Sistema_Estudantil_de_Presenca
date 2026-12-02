<%-- 
    
    Created on : 2 de dez. de 2026, 12:20:04
    Author     : Gabriella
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
        
            <h2>Professores Cadastrados</h2>
            <%
                request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"            

                //instancia da classe DAO
                ProfessorDAO profDAO = new ProfessorDAO();

                // Instancia de um array list, como parametro a classe professores               
                List<Professor> lista_professores = new ArrayList<>();
                // utilizando o metodo de consulta e armazenando em 1 variavel  
                lista_professores = profDAO.consultarGeral();                     

                out.println("<br> <b>Lista Simples Geral (Registros)</b> ");

                
                //inicio da lista
                int nreg=0; // inicialização da variavel  de contagem 
                for(int i=0; i<=lista_professores.size()-1 ;i++){ // for que percorre por tds os professores
                    
                    //saida
                    out.println("<br><br> <b>#</b> " + (i+1));
                    out.println("<br><b>Identificador:</b> " +lista_professores.get(i).getId());
                    out.println("<br><b>Nome Completo:</b> " + lista_professores.get(i).getNome());
                    out.println("<br><b>CPF:</b> " + lista_professores.get(i).getCpf());
                    out.println("<br><b>E-mail Institucional:</b> " + lista_professores.get(i).getEmail_Institucional());
                    out.println("<br><b>Telefone:</b> " + lista_professores.get(i).getTelefone());
                    out.println("<br><b>Sexo:</b> " + lista_professores.get(i).getSexo());
                    out.println("<br><b>Data de Cadastro:</b> " + lista_professores.get(i).getData_Cadastro());
                    out.println("<br><b>Data de Nascimento:</b> " + lista_professores.get(i).getData_Nascimento());
                    out.println("<br><b>Endereço:</b> " + lista_professores.get(i).getEndereco());
                    out.println("<br><b>Especialidade:</b> " + lista_professores.get(i).getEspecialidade());
                    out.println("<br><b>Formação:</b> " + lista_professores.get(i).getFormacao());
                     
                    nreg++; // acrescentando no ciclo do contador
                }      
                out.println("<br><br> <b>Total de Cursos</b>: " + nreg);  

                //fim da lista
            %>
    
    </body>
</html>
