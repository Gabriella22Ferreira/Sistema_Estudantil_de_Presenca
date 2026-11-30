/*  
    autor: Miguel Coutinho
 */
package model;

import java.sql.Date; //Para formatação de data

public class Aluno {

    private int id_aluno;
    private String nome_aluno;
    private String cpf_aluno;
    private String email_aluno;
    private String telefone_aluno;
    private String sexo_aluno;
    private Date data_cadastro_aluno;
    private Date data_nascimento_aluno;
    private String endereco_aluno;
    private String num_matricula;
    private boolean status;

    public Aluno(
            int id, String nome, String cpf, String email_Institucional,
            String telefone, String sexo, Date data_Cadastro, Date data_Nascimento,
            String endereco, String num_matricula, boolean status) {
        this.id_aluno = id;
        this.nome_aluno = nome;
        this.cpf_aluno = cpf;
        this.email_aluno = email_Institucional;
        this.telefone_aluno = telefone;
        this.sexo_aluno = sexo;
        this.data_cadastro_aluno = data_Cadastro;
        this.data_nascimento_aluno = data_Nascimento;
        this.endereco_aluno = endereco;
        this.num_matricula = num_matricula;
        this.status = status;
    }

    public Aluno() {
    }

    public int getId_aluno() {
        return id_aluno;
    }

    public String getNome_aluno() {
        return nome_aluno;
    }

    public String getCpf_aluno() {
        return cpf_aluno;
    }

    public String getEmail_aluno() {
        return email_aluno;
    }

    public String getTelefone_aluno() {
        return telefone_aluno;
    }

    public String getSexo_aluno() {
        return sexo_aluno;
    }

    public Date getData_cadastro_aluno() {
        return data_cadastro_aluno;
    }

    public Date getData_nascimento_aluno() {
        return data_nascimento_aluno;
    }

    public String getEndereco_aluno() {
        return endereco_aluno;
    }

    public String getNum_matricula() {
        return num_matricula;
    }

    public boolean isStatus() {
        return status;
    }

    public void setId_aluno(int id_aluno) {
        this.id_aluno = id_aluno;
    }

    public void setNome_aluno(String nome_aluno) {
        this.nome_aluno = nome_aluno;
    }

    public void setCpf_aluno(String cpf_aluno) {
        this.cpf_aluno = cpf_aluno;
    }

    public void setEmail_aluno(String email_aluno) {
        this.email_aluno = email_aluno;
    }

    public void setTelefone_aluno(String telefone_aluno) {
        this.telefone_aluno = telefone_aluno;
    }

    public void setSexo_aluno(String sexo_aluno) {
        this.sexo_aluno = sexo_aluno;
    }

    public void setData_cadastro_aluno(Date data_cadastro_aluno) {
        this.data_cadastro_aluno = data_cadastro_aluno;
    }

    public void setData_nascimento_aluno(Date data_nascimento_aluno) {
        this.data_nascimento_aluno = data_nascimento_aluno;
    }

    public void setEndereco_aluno(String endereco_aluno) {
        this.endereco_aluno = endereco_aluno;
    }

    public void setNum_matricula(String num_matricula) {
        this.num_matricula = num_matricula;
    }

    public void setStatus(boolean status) {
        this.status = status;
    }
    
}