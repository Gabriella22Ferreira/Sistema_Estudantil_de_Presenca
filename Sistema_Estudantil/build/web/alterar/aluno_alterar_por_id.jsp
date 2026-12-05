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
        
         <link href="../CSS/global.css" rel="stylesheet" type="text/css"/>
        <link href="../CSS/globalForm.css" rel="stylesheet" type="text/css"/>
        <link href="../CSS/estiloAlterarEExcluir.css" rel="stylesheet" type="text/css"/>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:ital,wght@0,100..900;1,100..900&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200&icon_names=arrow_circle_left" />

        <title>Alteração de Cadastro do Aluno</title>
    </head>
    <body>
        <a href="javascript:history.back()" class="btnVoltar"><span class="material-symbols-outlined"> arrow_circle_left </span></a>

        
        <div class="title">
        <h2>Formulário de ALteração do Aluno</h2>
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"

            //resganto o id atraves do parametro do form
            int id = Integer.parseInt(request.getParameter("id"));

            AlunoDAO alunoDAO = new AlunoDAO(); //instancia da DAO

            Aluno aluno = alunoDAO.consultarId(id); //execução do metodo de consulta por id

            if (aluno == null) { //verificando se obteve algum registro
                out.println("<p> <b>Aluno não cadastrado</p></div> ");
            } else {
                out.println("<p> Aluno encontrado!</p></div> ");

        %>   

        <!--    formulario preenchido com os campos preenchidos, de acordo com obj resgatado-->
        <form method="post" action="aluno_alteracao.jsp">
            
            <div class="campo">
                <label>ID: </label> 
                <input type="number" name="id" value="<%=aluno.getId_aluno()%>" readonly="true" > 
             </div>
            
             <div class="campo">
                <label>Nome Completo: </label>
                <input type="text" name="nome"  maxlength="100" value="<%=aluno.getNome_aluno()%>">
            </div>
            
             <div class="campo">
                <label>CPF: </label>
                <input type="text" name="cpf" placeholder="000.111.222-33" value="<%=aluno.getCpf_aluno()%>"  maxlength="15">
            </div>
            
            <div class="campo">
                <label>E-mail Institucional: </label>
                <input type="text" name="email_Institucional" placeholder="email@example.com"  value="<%=aluno.getEmail_aluno()%>" maxlength="100">
            </div>
             
            <div class="campo">
                <label>Telefone: </label>
                <input type="text" name="telefone" placeholder="(00) 00000-0000" value="<%=aluno.getTelefone_aluno()%>" maxlength="15">
            </div>
            

            <div class="campo">
                <label>Sexo *</label>
                <select name="sexo">
                    <option value="<%=aluno.getSexo_aluno()%>"><%=aluno.getSexo_aluno()%> - Atual </option>
                    <option value="M">Masculino</option>
                    <option value="F">Feminino</option>
                    <option value="N">Prefiro Não Identificar</option>         
                </select>
            </div>
            
            <div class="campo">
                <label>Endereço: (CEP)</label>
                <input type="text" name="endereco" placeholder="00000-000" value="<%=aluno.getEndereco_aluno()%>"" maxlength="10">
            </div>

            <div class="campo">
                <label>Data de Nascimento: </label>
                <input type="date" name="data_Nascimento"  value="<%=aluno.getData_nascimento_aluno()%>">
            </div>
            
            <div class="campo">
                <label>Número da Matrícula: </label>
                    <input type="text" name="num_matricula" value="<%=aluno.getNum_matricula()%>">
            </div>
            
            <div class="campo">
                <label>Status: </label>
                <select name="status">
                    <option value="<%=aluno.isStatus()%>"><%=aluno.isStatus()%> - Atual</option>
                    <option value="true">Ativo</option>
                    <option value="false">Inativo</option>
                </select>
            </div>

          <div class="campo">
                <label>Data de Cadastro: </label>
                <input type="date" name="data_Cadastro"  value="<%=aluno.getData_cadastro_aluno()%>">
            </div>

           <div class="btns">
                <input type="submit" value="Alterar">
                <input type="reset" value="Limpar">
            </div>
        </form>
        <%
            }
        %>
        <!--    fim do formulario-->
    </body>
</html>
