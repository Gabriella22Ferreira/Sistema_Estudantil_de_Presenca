
<%-- 
    Document   : controle_faltas_alterar_por_id.jsp
    Created on : 03 de dez. de 2026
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
        <link href="../CSS/estiloAlterarEExcluir.css" rel="stylesheet" type="text/css"/>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:ital,wght@0,100..900;1,100..900&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200&icon_names=arrow_circle_left" />

       
        <title>Alterar Falta</title>
    </head>
    <body>
        
        <a href="javascript:history.back()" class="btnVoltar"><span class="material-symbols-outlined"> arrow_circle_left </span></a>

        
        <div class="title">
        
        <h2>Formulário de Alteração de Falta</h2>


        <%
            request.setCharacterEncoding("UTF-8");

            // pegando o id enviado pelo formulario
            int id = Integer.parseInt(request.getParameter("id_falta"));

            ControleFaltasDAO faltaDAO = new ControleFaltasDAO();

            // buscando a falta pelo id
            ControleFaltas falta = faltaDAO.consultarId(id);

            if (falta == null) {

                out.println("<p>Falta não cadastrada!</p></div>");

            } else {

                out.println("<p>Falta encontrada!</p></div>");

        %>

        <!-- formulario com os dados da falta -->

        <form method="post" action="controle_faltas_alteracao.jsp">

            <div class="campo">
                <label>ID da Falta: </label> 
                <input type="number" name="id_falta" value="<%=falta.getId_falta()%>" readonly="true">
             </div>
            
           <div class="campo">
            <label>Aluno: </label>
            <select name="id_aluno" required>

                <%
                    // buscando os alunos cadastrados
                    try (Connection con = ConectaBanco.conectar()) {

                        String sqlAluno = "SELECT id_aluno, nome_aluno "
                                + "FROM aluno ORDER BY nome_aluno"; 

                        try (PreparedStatement ps = con.prepareStatement(sqlAluno);
                             ResultSet rs = ps.executeQuery()) {

                            while (rs.next()) {

                                int idAluno = rs.getInt("id_aluno");
                                String nomeAluno = rs.getString("nome_aluno");

                                // deixando selecionado o aluno atual
                                if (idAluno == falta.getId_aluno()) {
                %>

                <option value="<%=idAluno%>" selected>
                    <%=nomeAluno%> - Atual
                </option>

                <%
                                } else {
                %>

                <option value="<%=idAluno%>">
                    <%=nomeAluno%>
                </option>

                <%
                                }
                            }
                        }
                    }
                %>

            </select>
           </div>

             <div class="campo">
            <label>Curso: </label>
            <select name="id_curso" required>

                <%
                    // buscando os cursos cadastrados
                    try (Connection con = ConectaBanco.conectar()) {

                        String sqlCurso = "SELECT id, nome "
                                + "FROM cursos ORDER BY nome";

                        try (PreparedStatement ps = con.prepareStatement(sqlCurso);
                             ResultSet rs = ps.executeQuery()) {

                            while (rs.next()) {

                                int idCurso = rs.getInt("id");
                                String nomeCurso = rs.getString("nome");

                                // deixando selecionado o curso atual
                                if (idCurso == falta.getId_curso()) {
                %>

                <option value="<%=idCurso%>" selected>
                    <%=nomeCurso%> - Atual
                </option>

                <%
                                } else {
                %>

                <option value="<%=idCurso%>">
                    <%=nomeCurso%>
                </option>

                <%
                                }
                            }
                        }
                    }
                %>

            </select>
            </div>

            <div class="campo">
            <label>Professor: </label>
            <select name="id_professor" required>

                <%
                    // buscando os professores cadastrados
                    try (Connection con = ConectaBanco.conectar()) {

                        String sqlProfessor = "SELECT id, nome "
                                + "FROM professor ORDER BY nome";

                        try (PreparedStatement ps = con.prepareStatement(sqlProfessor);
                             ResultSet rs = ps.executeQuery()) {

                            while (rs.next()) {

                                int idProfessor = rs.getInt("id");
                                String nomeProfessor = rs.getString("nome");

                                // deixando selecionado o professor atual
                                if (idProfessor == falta.getId_professor()) {
                %>

                <option value="<%=idProfessor%>" selected>
                    <%=nomeProfessor%> - Atual
                </option>

                <%
                                } else {
                %>

                <option value="<%=idProfessor%>">
                    <%=nomeProfessor%>
                </option>

                <%
                                }
                            }
                        }
                    }
                %>

            </select>
            </div>

            <!-- preenchendo os campos com os dados já cadastrados -->

            <div class="campo">
            <label>Data da Falta*</label>
            <input type="date" name="data_falta"
                   value="<%=falta.getData_falta()%>" required>
            </div>

            <div class="campo">
            <label>Horário da Falta*</label>
            <input type="time" name="horario"
                   value="<%=falta.getHorario()%>" required>
            </div>

            <div class="campo">
            <label>Motivo da Falta</label>
            <input type="text" name="motivo_falta"
                   value="<%=falta.getMotivo_falta() == null ? "" : falta.getMotivo_falta()%>"
                   maxlength="200">
            </div>

            <div class="campo">
            <label>Falta Justificada?*</label>
            <select name="justificada" required>

                <option value="1" <%=falta.isJustificada() ? "selected" : ""%>>
                    Sim
                </option>

                <option value="0" <%=!falta.isJustificada() ? "selected" : ""%>>
                    Não
                </option>

            </select>
            </div>

            <div class="campo">
            <label>Observações</label>
            <textarea name="observacao" rows="5" cols="10"><%=falta.getObservacao() == null ? "" : falta.getObservacao()%></textarea>
            </div>
            

            <div class="btns">
                <input type="submit" value="Alterar">
                <input type="reset" value="Limpar">
            </div>

        </form>

        <%
            }
        %>

        <!-- fim do formulario -->

    </body>
</html>
