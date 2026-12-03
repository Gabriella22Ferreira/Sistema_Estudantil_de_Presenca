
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
        <title>Escola</title>
    </head>
    <body>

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

                out.println("<br><b>Falta alterada com sucesso!</b>");

            } else {

                out.println("<br><b>Falta NÃO alterada!</b>");

            }

            // Exibindo os dados -saida
            out.println("<br><b>Identificador:</b> " + falta.getId_falta());
            out.println("<br><b>ID do aluno:</b> " + falta.getId_aluno());
            out.println("<br><b>ID do curso:</b> " + falta.getId_curso());
            out.println("<br><b>ID do professor:</b> " + falta.getId_professor());
            out.println("<br><b>Data da falta:</b> " + falta.getData_falta());
            out.println("<br><b>Horário:</b> " + falta.getHorario());
            out.println("<br><b>Motivo:</b> " + falta.getMotivo_falta());
            out.println("<br><b>Justificada:</b> "
                    + (falta.isJustificada() ? "Sim" : "Não"));
            out.println("<br><b>Observações:</b> " + falta.getObservacao());

        %>

    </body>
</html>
