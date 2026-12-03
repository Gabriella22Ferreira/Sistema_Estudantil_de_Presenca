/*
    autor: Thalita
 */
package model;

import java.sql.Date;
import java.sql.Time;

/**
 *
 * @author thalita
 */
public class ControleFaltas {

    // Atributos
    private int id_falta;
    private int id_aluno;
    private int id_curso;
    private int id_professor;
    private Date data_falta;
    private Time horario;
    private String motivo_falta;
    private boolean justificada;
    private String observacao;
    private Date data_registro;

    // Métodos Construtores
    public ControleFaltas(
            int c_id_falta,
            int c_id_aluno,
            int c_id_curso,
            int c_id_professor,
            Date c_data_falta,
            Time c_horario,
            String c_motivo_falta,
            boolean c_justificada,
            String c_observacao,
            Date c_data_registro
    ) {
        this.id_falta = c_id_falta;
        this.id_aluno = c_id_aluno;
        this.id_curso = c_id_curso;
        this.id_professor = c_id_professor;
        this.data_falta = c_data_falta;
        this.horario = c_horario;
        this.motivo_falta = c_motivo_falta;
        this.justificada = c_justificada;
        this.observacao = c_observacao;
        this.data_registro = c_data_registro;
    }

    public ControleFaltas() {
    }

    // Métodos Getters

    public int getId_falta() {
        return id_falta;
    }

    public int getId_aluno() {
        return id_aluno;
    }

    public int getId_curso() {
        return id_curso;
    }

    public int getId_professor() {
        return id_professor;
    }

    public Date getData_falta() {
        return data_falta;
    }

    public Time getHorario() {
        return horario;
    }

    public String getMotivo_falta() {
        return motivo_falta;
    }

    public boolean isJustificada() {
        return justificada;
    }

    public String getObservacao() {
        return observacao;
    }

    public Date getData_registro() {
        return data_registro;
    }

    // Métodos Setters

    public void setId_falta(int id_falta) {
        this.id_falta = id_falta;
    }

    public void setId_aluno(int id_aluno) {
        this.id_aluno = id_aluno;
    }

    public void setId_curso(int id_curso) {
        this.id_curso = id_curso;
    }

    public void setId_professor(int id_professor) {
        this.id_professor = id_professor;
    }

    public void setData_falta(Date data_falta) {
        this.data_falta = data_falta;
    }

    public void setHorario(Time horario) {
        this.horario = horario;
    }

    public void setMotivo_falta(String motivo_falta) {
        this.motivo_falta = motivo_falta;
    }

    public void setJustificada(boolean justificada) {
        this.justificada = justificada;
    }

    public void setObservacao(String observacao) {
        this.observacao = observacao;
    }

    public void setData_registro(Date data_registro) {
        this.data_registro = data_registro;
    }

}