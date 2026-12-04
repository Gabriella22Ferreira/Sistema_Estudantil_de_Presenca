<%-- 
    Document   : professor_consultar.jsp
    Created on : 2 de dez. de 2026, 16:06:45
    Author     : Gabriella
--%>
<!--importação de utilitarios-->
<%@page import="model.Professor"%>
<%@page import="model.DAO.ProfessorDAO"%>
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

        
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Professor Consulta</title>
    </head>
    <body>
        
        
                 <a href="javascript:history.back()" class="btnVoltar"><span class="material-symbols-outlined"> arrow_circle_left </span></a>

        
        <div class="title">
            <h2>Resultado da Consulta Professor</h2>
            
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"

            // armazenando o nome consultado e resgatado pelo form
            String nome = request.getParameter("professor_nome");

            //instancia da classe DAO
            ProfessorDAO profDAO = new ProfessorDAO();

            // Instancia de um obj  e a chamada do metodo consultar pelo nome
            Professor prof = profDAO.consultarNome(nome);

            if (prof.getId() == 0) { // verificando se houve alguma linha de resultado
                out.println("<p>Professor Não encontrado!</p></div> ");
            } else {
                out.println("<p>Professor Localizado!</p></div> ");
                // Saída , caso tenha resultado
                ;
                
                    out.println("<div class=\"resultado_professor\">"
                        + "<p><strong>Identificador:</strong> " + prof.getId() + "</p>"
                        + "<p><strong>Nome Completo:</strong> " + prof.getNome() + "</p>"
                        + "<p><strong>CPF:</strong> " + prof.getCpf() + "</p>"
                        + "<p><strong>E-mail Institucional:</strong> " + prof.getEmail_Institucional() + "</p>"
                        + "<p><strong>Telefone:</strong> " + prof.getTelefone() + "</p>"
                        + "<p><strong>Sexo:</strong> " + prof.getSexo() + "</p>"
                        + "<p><strong>Data de Cadastro:</strong> " + prof.getData_Cadastro() + "</p>"
                        + "<p><strong>Data de Nascimento:</strong> " + prof.getData_Nascimento() + "</p>"
                        + "<p><strong>Endereço:</strong> " + prof.getEndereco() + "</p>"
                        + "<p><strong>Especialidade:</strong> " + prof.getEspecialidade() + "</p>"
                        + "<p><strong>Formação:</strong> " + prof.getFormacao() + "</p>"
                        + "</div>");
            }
        %>
    </body>
</html>
