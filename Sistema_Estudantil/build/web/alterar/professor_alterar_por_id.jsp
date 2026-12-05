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
        
        <link href="../CSS/global.css" rel="stylesheet" type="text/css"/>
        <link href="../CSS/globalForm.css" rel="stylesheet" type="text/css"/>
        <link href="../CSS/estiloAlterarEExcluir.css" rel="stylesheet" type="text/css"/>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:ital,wght@0,100..900;1,100..900&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200&icon_names=arrow_circle_left" />

        
        <title>Alteração de dado do Professor</title>
    </head>
    <body>
         <a href="javascript:history.back()" class="btnVoltar"><span class="material-symbols-outlined"> arrow_circle_left </span></a>

        
        <div class="title">
        
        <h2>Formulário de Alteração do Professor</h2>
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"

            //resganto o id atraves do parametro do form
            int id = Integer.parseInt(request.getParameter("id"));
            
            ProfessorDAO profDAO = new ProfessorDAO(); //instancia da DAO

            Professor prof = new Professor(); 
            prof = profDAO.consultarId(id); //execução do metodo de consulta por id

            if (prof.getId() == 0) { //verificando se obteve algum registro
                out.println("<p>Professor não cadastrado</p></div> ");
            } else {
                out.println("<p> Professor encontrado! </p></div>");
            }
        %>   
        
<!--    formulario preenchido com os campos preenchidos, de acordo com obj resgatado-->
        <form method="post" action="professor_alteracao.jsp">
            
            <div class="campo">
                <label>ID: </label> 
                <input type="number" name="id" value="<%=prof.getId()%>" readonly="true" > 
             </div>
            
           <div class="campo">
                <label>Nome Completo: </label>
                <input type="text" name="nome"  maxlength="100" value="<%=prof.getNome()%>">
            </div>
            
            <div class="campo">
                <label>CPF: </label>
                <input type="text" name="cpf" placeholder="000.111.222-33" value="<%=prof.getCpf()%>"  maxlength="15">
            </div>
            
            <div class="campo">
                <label>E-mail Institucional: </label>
                <input type="text" name="email_Institucional" placeholder="email@example.com" value="<%=prof.getEmail_Institucional()%>" maxlength="100">
            </div>
            
            <div class="campo">
                <label>Telefone: </label>
                <input type="text" name="telefone" placeholder="(00) 00000-0000" value="<%=prof.getTelefone()%>" maxlength="15">
            </div>
            
          <div class="campo">
                <label>Sexo *</label>
                <select name="sexo">
                    <option value="<%=prof.getSexo()%>"><%=prof.getSexo()%> - Atual </option>
                    <option value="M">Masculino</option>
                    <option value="F">Feminino</option>
                    <option value="N">Prefiro Não Identificar</option>         
                </select>
            </div>
            
            <div class="campo">
                <label>Endereço: (CEP)</label>
                <input type="text" name="endereco" placeholder="00000-000" value="<%=prof.getEndereco()%>" maxlength="10">
            </div>
            
            
            <div class="campo">
                <label>Data de Nascimento: </label>
                <input type="date" name="data_Nascimento"  value="<%=prof.getData_Nascimento()%>">
            </div>
            

            <div class="campo">
                <label>Especialidade: </label>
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
            </div>

            <div class="campo">
                <label>Formação: </label>
                <select name="formacao">
                    <option value="<%=prof.getFormacao()%>"><%=prof.getFormacao()%> - Atual</option>
                    <option value="tecnologo">Tecnologo</option>
                     <option value="bacharelado">Bacharelado</option>
                    <option value="mestrado">Mestrado</option>
                    <option value="Doutorado">Doutorado</option>
                </select>
            </div>
            
            <div class="campo">
                <label>Data de Cadastro: *</label>
                <input type="date" name="data_Cadastro"  value="<%=prof.getData_Cadastro()%>">
            </div>
                    


              <div class="btns">
                <input type="submit" value="Alterar">
                <input type="reset" value="Limpar">
            </div>
        </form>   
<!--    fim do formulario-->
    </body>
</html>
