public with sharing class Livro {
    private Id idLivro;
    private String titulo;
    private String autor;
    private Integer anoLancamento;
    private Date dtEmprestimo;
    private Date dtPrevDevolucao;
    private Boolean disponivel;
    private Id usuario;

    public Id getIdLivro() { return idLivro; }
    public String getTitulo() { return titulo; }
    public String getAutor() { return autor; }
    public Integer getAnoLancamento() { return anoLancamento; }
    public Date getDtEmprestimo() { return dtEmprestimo; }
    public Date getDtPrevDevolucao() { return dtPrevDevolucao; }
    public getDisponivel() {return disponivel;}
    public Id getUsuario() { return usuario; }

    public Livro(Id idLivro, String titulo, String autor, Integer anoLancamento) {
        this.idLivro = idLivro;
        this.titulo = titulo;
        this.autor = autor;
        this.anoLancamento = anoLancamento;
        disponivel = true;
    }

    public emprestar(Id idUser, Date dtEmprestimo, Date dtPrevDevolucao){
        if(disponivel){
            this.usuario = idUser;
            this.dtEmprestimo = dtEmprestimo;
            this.dtPrevDevolucao = dtPrevDevolucao;
            disponivel = false;
            return true;
        } else {
            return false;
        }
    }

    public devolver(){
        usuario = null;
        dtPrevDevolucao = null;
        dtEmprestimo = null;
        disponivel = true;
    }

}