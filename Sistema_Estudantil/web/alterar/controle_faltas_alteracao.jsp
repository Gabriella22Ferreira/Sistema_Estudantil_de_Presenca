
<%-- 
    Document   : controle_faltas_alteracao.jsp
    Created on : 03 de dez. de 2026
    Author     : thalita
--%>

<!--importação de arquivos utilitários-->
<%@page import="model.ControleFaltas"%>
<%@page import="model.DAO.ControleFaltasDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        
        <link href="../CSS/global.css" rel="stylesheet" type="text/css"/>
        <link href="../CSS/globalForm.css" rel="stylesheet" type="text/css"/>
        <link href="../CSS/globalConsulta.css" rel="stylesheet" type="text/css"/>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:ital,wght@0,100..900;1,100..900&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200&icon_names=arrow_circle_left" />

        <title>Alterar Falta</title>
    </head>
    <body>

        <a href="javascript:history.back()" class="btnVoltar"><span class="material-symbols-outlined"> arrow_circle_left </span></a>

        <div class="title">
        <h2>Alterar Controle de Faltas</h2>

        <%
            request.setCharacterEncoding("UTF-8");

            // Recuperando o ID da falta enviado pelo formulário
            int id_falta = Integer.parseInt(
                    request.getParameter("id_falta")
            );

            // Recuperando os ids relacionados
            int id_aluno = Integer.parseInt(
                    request.getParameter("id_aluno")
            );

            int id_curso = Integer.parseInt(
                    request.getParameter("id_curso")
            );

            int id_professor = Integer.parseInt(
                    request.getParameter("id_professor")
            );

            // Convertendo a data para Date
            java.sql.Date data_falta = java.sql.Date.valueOf(
                    request.getParameter("data_falta")
            );

            // Convertendo o horario Time
            String horarioInformado = request.getParameter("horario");

            java.sql.Time horario = java.sql.Time.valueOf(
                    horarioInformado.length() == 5
                    ? horarioInformado + ":00"
                    : horarioInformado
            );

            // Recuperando os outros campos
            String motivo_falta = request.getParameter("motivo_falta");

            boolean justificada = "1".equals(
                    request.getParameter("justificada")
            );

            String observacao = request.getParameter("observacao");

            // Criando o obj ControleFaltas com o ID original, ja resgtdo
            ControleFaltas falta = new ControleFaltas(
                    id_falta,
                    id_aluno,
                    id_curso,
                    id_professor,
                    data_falta,
                    horario,
                    motivo_falta,
                    justificada,
                    observacao,
                    null
            );

            // Executando a alteracao
            ControleFaltasDAO faltaDAO = new ControleFaltasDAO();

            if (faltaDAO.alterar(falta)) {

                out.println("<p>Falta alterada com sucesso!</p></div>");

            } else {

                out.println("<p>Falta NÃO alterada!</p></div>");

            }

            // Exibindo os dados -saida
          out.println("<div class=\"resultado\">"
            + "<p><strong>Identificador:</strong> " + falta.getId_falta() + "</p>"
            + "<p><strong>ID do aluno:</strong> " + falta.getId_aluno() + "</p>"
            + "<p><strong>ID do curso:</strong> " + falta.getId_curso() + "</p>"
            + "<p><strong>ID do professor:</strong> " + falta.getId_professor() + "</p>"
            + "<p><strong>Data da falta:</strong> " + falta.getData_falta() + "</p>"
            + "<p><strong>Horário:</strong> " + falta.getHorario() + "</p>"
            + "<p><strong>Motivo:</strong> " + falta.getMotivo_falta() + "</p>"
            + "<p><strong>Justificada:</strong> " + (falta.isJustificada() ? "Sim" : "Não") + "</p>"
            + "<p><strong>Observações:</strong> " + falta.getObservacao() + "</p>"
            + "</div>");
        %>

    </body>
</html>
