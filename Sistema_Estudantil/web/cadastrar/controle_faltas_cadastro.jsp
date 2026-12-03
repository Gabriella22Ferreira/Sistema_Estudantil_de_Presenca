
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
        <title>Escola</title>
    </head>
    <body>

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

                out.println("<br><b>Falta cadastrada com sucesso!</b>");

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

                            out.println("<br><b>Identificador:</b> " + falta.getId_falta());

                            out.println("<br><b>ID do Aluno:</b> " + falta.getId_aluno());
                            out.println("<br><b>Nome do Aluno:</b> " + rs.getString("nome_aluno"));

                            out.println("<br><b>ID do Curso:</b> " + falta.getId_curso());
                            out.println("<br><b>Nome do Curso:</b> " + rs.getString("nome_curso"));

                            out.println("<br><b>ID do Professor:</b> " + falta.getId_professor());
                            out.println("<br><b>Nome do Professor:</b> " + rs.getString("nome_professor"));

                            out.println("<br><b>Data da Falta:</b> " + falta.getData_falta());
                            out.println("<br><b>Horário:</b> " + falta.getHorario());
                            out.println("<br><b>Motivo:</b> " + falta.getMotivo_falta());
                            out.println("<br><b>Justificada:</b> " + (falta.isJustificada() ? "Sim" : "Não"));
                            out.println("<br><b>Observações:</b> " + falta.getObservacao());

                        } else {

                            out.println("<br><b>Não foi possível localizar os dados cadastrados.</b>");

                        }
                    }

                } catch (Exception e) {

                    out.println("<br><b>Erro ao consultar os nomes:</b> " + e.getMessage());

                }

            } else {

                out.println("<br><b>Falta NÃO cadastrada!</b>");

            }
        %>

       

    </body>
</html>
