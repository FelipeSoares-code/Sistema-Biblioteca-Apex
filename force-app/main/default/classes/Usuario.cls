public with sharing class Usuario {
  private id idUser;
  private Sring nome;
  private Date dtNascimento;
  private Date dtCadastro;
  private String cpf;
  private Endereco endereco;
  private List<Livro> livrosEmprestados = new List<Livro>();

  public List<Livro> getLivrosEmprestados() {
    return livrosEmprestados;
  }

  public void setLivrosEmprestados(List<Livro> livrosEmprestados) {
    this.livrosEmprestados = livrosEmprestados;
  }

  public id getIdUser() {
    return idUser;
  }

  public void setIdUser(id idUser) {
    this.idUser = idUser;
  }

  public String getNome() {
    return nome;
  }

  public void setNome(String nome) {
    this.nome = nome;
  }

  public Date getDtNascimento() {
    return dtNascimento;
  }

  public void setDtNascimento(Date dtNascimento) {
    this.dtNascimento = dtNascimento;
  }

  public Date getDtCadastro() {
    return dtCadastro;
  }

  public void setDtCadastro(Date dtCadastro) {
    this.dtCadastro = dtCadastro;
  }

  public String getCpf() {
    return cpf;
  }

  public void setCpf(String cpf) {
    this.cpf = cpf;
  }

  public Endereco getEndereco() {
    return endereco;
  }

  public void setEndereco(Endereco endereco) {
    this.endereco = endereco;
  }

  public Usuario() {
  }

  public Usuario(
    id idUser,
    String nome,
    Date dtNascimento,
    Date dtCadastro,
    String cpf,
    Endereco endereco
  ) {
    this.idUser = idUser;
    this.nome = nome;
    this.dtNascimento = dtNascimento;
    this.dtCadastro = dtCadastro;
    this.cpf = cpf;
    this.endereco = endereco;
  }
}
