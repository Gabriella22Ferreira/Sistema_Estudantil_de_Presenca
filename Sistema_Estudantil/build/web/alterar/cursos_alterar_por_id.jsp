<%-- 
    Document   : cursos_alterar_por_id.jsp
    Created on : 21 de nov. de 2026, 13:27:14
    Author     : thalita
--%>

<%@page import="model.Cursos"%>
<%@page import="model.DAO.CursosDAO"%>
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

        <title>Alteração Curso</title>
    </head>
    <body>
        
        <a href="javascript:history.back()" class="btnVoltar"><span class="material-symbols-outlined"> arrow_circle_left </span></a>

        
        <div class="title">
        
        <h2>Formulário de Alteração curso</h2>
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"

            //resganto o id atraves do parametro do form
            int id = Integer.parseInt(request.getParameter("id"));
            
            CursosDAO cursoDAO = new CursosDAO(); //instancia da DAO

            Cursos curso = new Cursos(); //instancia de um curso
            curso = cursoDAO.consultarId(id); //execução do metodo de consulta por id

            if (curso.getId() == 0) { //verificando se obteve algum registro
                out.println("<p>Curso não cadastrado</p></div> ");
            } else {
                out.println("<p> Curso encontrado! </p></div> ");
            }
        %>   
        
<!--    formulario preenchido com os campos preenchidos, de acordo com obj resgatado-->
        <form method="post" action="curso_alteracao.jsp">
            
             <div class="campo">
                <label>ID: </label> 
                <input type="number" name="id" value="<%=curso.getId()%>" readonly="true" > 
             </div>
                
                <div class="campo">
                <label>Nome do Curso: *</label>
                <input type="text" name="nome"  maxlength="100" value="<%=curso.getNome()%>">
            </div>

            <div class="campo">
                <label>Carga horária tota: *</label>
                <input type="number" name="carga_horaria"  value="<%=curso.getCarga_horaria()%>">
           </div>
            
            <div class="campo">
                <label>Data de início das aulas: *</label>
                <input type="date" name="data_inicio" value="<%=curso.getData_inicio()%>">
            </div>
            
            <div class="campo">
                <label>Data de término das aulas: *</label>
                <input type="date" name="data_termino" value="<%=curso.getData_termino()%>" >
            </div>
            
            <div class="campo">
                <label>Nível de formação: *</label>
                <select name="nivel_curso">
                    <option value="<%=curso.getNivel_curso()%>"><%=curso.getNivel_curso()%> - Atual</option>
                    <option value="Profissionalizante">Profissionalizante</option>
                    <option value="Técnico">Técnico</option>
                </select>
            </div>

            <div class="campo">
            <label>Descrição: (opcional)</label>
            <textarea  name="descricao" placeholder="Mais detalhes se quiser..." rows="4" cols="30" ><%=curso.getDescricao()%></textarea>
            </div>

            <div class="campo">
                <label>Status: *</label>
                <select name="status">
                    <option value="<%=curso.getStatus()%>"><%=curso.getStatus()%> - Atual</option>
                    <option value="ativo">Ativo</option>
                    <option value="inativo">Inativo</option>
                </select>
            </div>
            
            <div class="campo">
                <label>Valor Mensalidade: *</label>
                <input type="number" placeholder="(R$) 00,00" name="valor_mensalidade" value="<%=curso.getValor_mensalidade()%>"> 
            </div>
            
            <div class="campo">
                <label>Área de conhecimento: *</label>
                <select name="area_conhecimento">
                    <option value="<%=curso.getArea_conhecimento()%>"><%=curso.getArea_conhecimento()%> - Atual</option>
                    <option value="Costura">Costura</option>
                    <option value="Informática">Informática</option>
                    <option value="Nutrição">Nutrição</option>
                    <option value="Desenho">Desenho</option>
                    <option value="Idiomas">Idiomas</option>
                    <option value="Mecânica">Mecânica</option>
                    <option value="Contabilidade">Contabilidade</option>
                </select>
           </div>
                
               
              <div class="btns">
                <input type="submit" value="Alterar">
                <input type="reset" value="Limpar">
            </div>
                    
        </form>   
<!--    fim do formulario-->
    </body>
</html>
