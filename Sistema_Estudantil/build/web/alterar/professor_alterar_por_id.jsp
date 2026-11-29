<%-- 
    Document   : professor_alterar_por_id.jsp
    Created on : 28 de nov. de 2026, 13:27:14
    Author     : Gabriella
--%>

<%@page import="model.Professor"%>
<%@page import="model.DAO.ProfessorDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Alteração de dado do Professor</title>
    </head>
    <body>
        <h2>Alteração de dado do Professor</h2>
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"

            //resganto o id atraves do parametro do form
            int id = Integer.parseInt(request.getParameter("id"));
            
            ProfessorDAO profDAO = new ProfessorDAO(); //instancia da DAO

            Professor prof = new Professor(); 
            prof = profDAO.consultarId(id); //execução do metodo de consulta por id

            if (prof.getId() == 0) { //verificando se obteve algum registro
                out.println("<br> <b>Professor não cadastrado</b> ");
            } else {
                out.println("<br> Professor encontrado! ");
            }
        %>   
        
<!--    formulario preenchido com os campos preenchidos, de acordo com obj resgatado-->
        <form method="post" action="professor_alteracao.jsp">
            <p>ID <input type="number" name="id" value="<%=prof.getId()%>" readonly="true" > </p> 
            <p>Nome Completo <input type="text" name="nome" value="<%=prof.getNome()%>"> </p>
            <p>CPF <input type="text" name="cpf" value="<%=prof.getCpf()%>"> </p>
            <p>E-mail Institucional <input type="text" name="email_Institucional" value="<%=prof.getEmail_Institucional()%>"> </p>
            <p>Telefone <input type="text" name="telefone" value="<%=prof.getTelefone()%>"> </p>
            
            <label>Sexo *</label>
                <select name="sexo">
                    <option value="<%=prof.getSexo()%>"><%=prof.getSexo()%> - Atual </option>
                    <option value="M">Masculino</option>
                    <option value="F">Feminino</option>
                    <option value="N">Prefiro Não Identificar</option>         
                </select>
            
            <p>Data de Cadastro <input type="date" name="data_Cadastro" value="<%=prof.getData_Cadastro()%>"> </p>
            <p>Data de Nascimento <input type="date" name="data_Nascimento" value="<%=prof.getData_Nascimento()%>"> </p>
            <p>Endereço <input type="text" name="endereco" value="<%=prof.getEndereco()%>"> </p>


            <label>Especialidade *</label>
            <select name="especialidade">
                <option value="<%=prof.getEspecialidade()%>"><%=prof.getEspecialidade()%> - Atual</option>
                <option value="Costura">Costura</option>
                <option value="Informática">Informática</option>
                <option value="Nutrição">Nutrição</option>
                <option value="Desenho">Desenho</option>
                <option value="Idiomas">Idiomas</option>
                <option value="Mecânica">Mecânica</option>
                <option value="Contabilidade">Contabilidade</option>
            </select>
            <br>


            <label>Formação: *</label>
                <select name="formacao">
                    <option value="<%=prof.getFormacao()%>"><%=prof.getFormacao()%> - Atual</option>
                    <option value="tecnologo">Tecnologo</option>
                     <option value="bacharelado">Bacharelado</option>
                    <option value="mestrado">Mestrado</option>
                    <option value="Doutorado">Doutorado</option>
                </select>

            <br>

            <p> <input type="submit" value="Alterar">
                <input type="reset" value="Limpar">
            </p>
        </form>   
<!--    fim do formulario-->
    </body>
</html>
