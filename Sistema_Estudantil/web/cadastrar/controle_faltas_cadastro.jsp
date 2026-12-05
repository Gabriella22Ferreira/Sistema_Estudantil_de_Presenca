
<%-- 
    Document   : controle_faltas_cadastro.jsp
    Author     : thalita
--%>
<%@page import="model.ControleFaltas"%>
<%@page import="model.DAO.ControleFaltasDAO"%>
<%@page import="java.sql.*"%>
<%@page import="config.ConectaBanco"%>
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

        
        <title>Controle de Faltas</title>
    </head>
    <body>

         <a href="javascript:history.back()" class="btnVoltar"><span class="material-symbols-outlined"> arrow_circle_left </span></a>

         <div class="title">
        <h2>Cadastro de Faltas</h2>

        <%
            request.setCharacterEncoding("UTF-8");

            // Convertendo a data para Date
            java.sql.Date data_falta = java.sql.Date.valueOf(
                    request.getParameter("data_falta")
            );

            // Convertendo o horário para time
            String horarioInformado = request.getParameter("horario");

            java.sql.Time horario = java.sql.Time.valueOf(
                    horarioInformado.length() == 5
                    ? horarioInformado + ":00"
                    : horarioInformado
            );

            // convertendo a justificativa para boolean
            boolean justificada = "1".equals(
                    request.getParameter("justificada")
            );

            // instancia/criacao do objeto ControleFaltas
            ControleFaltas falta = new ControleFaltas(
                    0,
                    Integer.parseInt(request.getParameter("id_aluno")),
                    Integer.parseInt(request.getParameter("id_curso")),
                    Integer.parseInt(request.getParameter("id_professor")),
                    data_falta,
                    horario,
                    request.getParameter("motivo_falta"),
                    justificada,
                    request.getParameter("observacao"),
                    null
            );

            // exe o cadastro
            ControleFaltasDAO faltaDAO = new ControleFaltasDAO();

            if (faltaDAO.cadastrar(falta)) {

                out.println("<p>Falta cadastrada com sucesso!</p></div>");

                // consultando os nomes do aluno, curso e professor.....
                String sql = "SELECT "
                        + "a.nome_aluno, "
                        + "c.nome AS nome_curso, "
                        + "p.nome AS nome_professor "
                        + "FROM controle_faltas f "
                        + "INNER JOIN aluno a ON f.id_aluno = a.id_aluno "
                        + "INNER JOIN cursos c ON f.id_curso = c.id "
                        + "INNER JOIN professor p ON f.id_professor = p.id "
                        + "WHERE f.id_falta = ?";

                try (Connection con = ConectaBanco.conectar();
                     PreparedStatement ps = con.prepareStatement(sql)) {

                    ps.setInt(1, falta.getId_falta());

                    try (ResultSet rs = ps.executeQuery()) {

                        if (rs.next()) {

                            out.println("<div class=\"resultado\">"
                            + "<p><strong>Identificador:</strong> " + falta.getId_falta() + "</p>"
                            + "<p><strong>ID do Aluno:</strong> " + falta.getId_aluno() + "</p>"
                            + "<p><strong>Nome do Aluno:</strong> " + rs.getString("nome_aluno") + "</p>"
                            + "<p><strong>ID do Curso:</strong> " + falta.getId_curso() + "</p>"
                            + "<p><strong>Nome do Curso:</strong> " + rs.getString("nome_curso") + "</p>"
                            + "<p><strong>ID do Professor:</strong> " + falta.getId_professor() + "</p>"
                            + "<p><strong>Nome do Professor:</strong> " + rs.getString("nome_professor") + "</p>"
                            + "<p><strong>Data da Falta:</strong> " + falta.getData_falta() + "</p>"
                            + "<p><strong>Horário:</strong> " + falta.getHorario() + "</p>"
                            + "<p><strong>Motivo:</strong> " + falta.getMotivo_falta() + "</p>"
                            + "<p><strong>Justificada:</strong> " + (falta.isJustificada() ? "Sim" : "Não") + "</p>"
                            + "<p><strong>Observações:</strong> " + falta.getObservacao() + "</p>"
                            + "</div>");

                        } else {

                            out.println("<p>Não foi possível localizar os dados cadastrados.</p></div>");

                        }
                    }

                } catch (Exception e) {

                    out.println("<p>Erro ao consultar os nomes: </p></div> " + e.getMessage());

                }

            } else {

                out.println("<p>Falta NÃO cadastrada!</p></div>");

            }
        %>

       

    </body>
</html>
