<%-- 
    Document   : aluno_alterar_por_id
    Created on : 1 de dez. de 2026, 09:54:33
    Author     : Miguel Coutinho
--%>

<%@page import="model.Aluno"%>
<%@page import="model.DAO.AlunoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Alteração de Cadastro do Aluno</title>
    </head>
    <body>
        <h2>Alteração de Cadastro do Aluno</h2>
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"

            //resganto o id atraves do parametro do form
            int id = Integer.parseInt(request.getParameter("id"));

            AlunoDAO alunoDAO = new AlunoDAO(); //instancia da DAO

            Aluno aluno = alunoDAO.consultarId(id); //execução do metodo de consulta por id

            if (aluno == null) { //verificando se obteve algum registro
                out.println("<br> <b>Aluno não cadastrado</b> ");
            } else {
                out.println("<br> Aluno encontrado! ");

        %>   

        <!--    formulario preenchido com os campos preenchidos, de acordo com obj resgatado-->
        <form method="post" action="aluno_alteracao.jsp">
            <p>ID <input type="number" name="id" value="<%=aluno.getId_aluno()%>" readonly="true" > </p> 
            <p>Nome Completo <input type="text" name="nome" value="<%=aluno.getNome_aluno()%>"> </p>
            <p>CPF <input type="text" name="cpf" value="<%=aluno.getCpf_aluno()%>"> </p>
            <p>E-mail Institucional <input type="text" name="email_Institucional" value="<%=aluno.getEmail_aluno()%>"> </p>
            <p>Telefone <input type="text" name="telefone" value="<%=aluno.getTelefone_aluno()%>"> </p>

            <label>Sexo *</label>
            <select name="sexo">
                <option value="<%=aluno.getSexo_aluno()%>"><%=aluno.getSexo_aluno()%> - Atual </option>
                <option value="M">Masculino</option>
                <option value="F">Feminino</option>
                <option value="N">Prefiro Não Identificar</option>         
            </select>

            <p>Data de Cadastro <input type="date" name="data_Cadastro" value="<%=aluno.getData_cadastro_aluno()%>"> </p>
            <p>Data de Nascimento <input type="date" name="data_Nascimento" value="<%=aluno.getData_nascimento_aluno()%>"> </p>
            <p>Endereço <input type="text" name="endereco" value="<%=aluno.getEndereco_aluno()%>"> </p>
            <p>Número da Matrícula<input type="text" name="num_matricula" value="<%=aluno.getNum_matricula()%>"></p>

            <label>Status: *</label>
            <select name="status">
                <option value="<%=aluno.isStatus()%>"><%=aluno.isStatus()%> - Atual</option>
                <option value="true">Ativo</option>
                <option value="false">Inativo</option>
            </select>

            <br>

            <p> <input type="submit" value="Alterar">
                <input type="reset" value="Limpar">
            </p>
        </form>
        <%
            }
        %>
        <!--    fim do formulario-->
    </body>
</html>
