
<%-- 
    Document   : controle_faltas_consulta_geral_simples
    Created on : 03 de dez. de 2026
    Author     : thalita
--%>

<!--importação de utilitarios-->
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
        <h2>Faltas Cadastradas - simplificado</h2>
        <table>
            <%
                request.setCharacterEncoding("UTF-8");

                // consulta geral das faltas com os nomes relacionados
                String sql = "SELECT "
                        + "f.id_falta, "
                        + "f.id_aluno, "
                        + "a.nome_aluno, "
                        + "f.id_curso, "
                        + "c.nome AS nome_curso, "
                        + "f.id_professor, "
                        + "p.nome AS nome_professor, "
                        + "f.data_falta, "
                        + "f.horario, "
                        + "f.motivo_falta, "
                        + "f.justificada, "
                        + "f.observacao "
                        + "FROM controle_faltas f "
                        + "INNER JOIN aluno a ON f.id_aluno = a.id_aluno "
                        + "INNER JOIN cursos c ON f.id_curso = c.id "
                        + "INNER JOIN professor p ON f.id_professor = p.id "
                        + "ORDER BY f.data_falta DESC";

                int nreg = 0;

                try (Connection con = ConectaBanco.conectar();
                     PreparedStatement ps = con.prepareStatement(sql);
                     ResultSet rs = ps.executeQuery()) {

            %>

            <!-- INICIO tabela -->
            <tr>
                <th>Id. Falta</th>
                <th>Id. Aluno</th>
                <th>Nome do Aluno</th>
                <th>Id. Curso</th>
                <th>Nome do Curso</th>
                <th>Id. Professor</th>
                <th>Nome do Professor</th>
                <th>Data da Falta</th>
                <th>Horário</th>
                <th>Motivo</th>
                <th>Justificada</th>
                <th>Observações</th>
            </tr>

            <%
                    // percorrendo .registros
                    while (rs.next()) {
            %>

            <tr>
                <!-- SAIDA -->
                <td><%= rs.getInt("id_falta") %></td>
                <td><%= rs.getInt("id_aluno") %></td>
                <td><%= rs.getString("nome_aluno") %></td>
                <td><%= rs.getInt("id_curso") %></td>
                <td><%= rs.getString("nome_curso") %></td>
                <td><%= rs.getInt("id_professor") %></td>
                <td><%= rs.getString("nome_professor") %></td>
                <td><%= rs.getDate("data_falta") %></td>
                <td><%= rs.getTime("horario") %></td>
                <td><%= rs.getString("motivo_falta") %></td>
                <td><%= rs.getBoolean("justificada") ? "Sim" : "Não" %></td>
                <td><%= rs.getString("observacao") %></td>
            </tr>

            <%
                        nreg++;
                    }

                } catch (Exception e) {
                    out.println("<tr><td colspan='12'>Erro ao consultar faltas: "
                            + e.getMessage() + "</td></tr>");
                }

                out.println("<br><br> <b>Total de Faltas</b>: " + nreg);
            %>

        </table>
        <!-- FIM tabela -->

    </body>
</html>
