public with sharing abstract class ItensBiblioteca {
  private Id id;
  private String titulo;
  private String autor;
  private String genero;
  private Integer anoLancamento;
  private Date dtEmprestimo;
  private Date dtPrevDevolucao;
  private Boolean disponivel;
  private Id usuario;

  public Id getId() {
    return id;
  }
  public String getGenero() {
    return genero;
  }
  public String getTitulo() {
    return titulo;
  }
  public String getAutor() {
    return autor;
  }
  public Integer getAnoLancamento() {
    return anoLancamento;
  }
  public Date getDtEmprestimo() {
    return dtEmprestimo;
  }
  public Date getDtPrevDevolucao() {
    return dtPrevDevolucao;
  }
  public getDisponivel() {
    return disponivel;
  }
  public Id getUsuario() {
    return usuario;
  }
  public void setId(Id id) {
    this.id = id;
  }
  public void setGenero(String genero) {
    this.genero = genero;
  }
  public void setTitulo(String titulo) {
    this.titulo = titulo;
  }
  public void setAutor(String autor) {
    this.autor = autor;
  }
  public void setAnoLancamento(Integer anoLancamento) {
    this.anoLancamento = anoLancamento;
  }
  public void setDtEmprestimo(Date dtEmprestimo) {
    this.dtEmprestimo = dtEmprestimo;
  }
  public void setDtPrevDevolucao(Date dtPrevDevolucao) {
    this.dtPrevDevolucao = dtPrevDevolucao;
  }
  public void setDisponivel(Boolean disponivel) {
    this.disponivel = disponivel;
  }
  public void setUsuario(Id usuario) {
    this.usuario = usuario;
  }

  public ItensBiblioteca() {
  }

  public abstract Date prazoDevolucao();

  public emprestar(Id idUser, Date dtEmprestimo, Date dtPrevDevolucao) {
    if (disponivel) {
      this.usuario = idUser;
      this.dtEmprestimo = dtEmprestimo;
      this.dtPrevDevolucao = prazoDevolucao();
      disponivel = false;
      return true;
    } else {
      throw new ItemIndisponivelException('item indisponível');
    }
  }

  public devolver() {
    usuario = null;
    dtPrevDevolucao = null;
    dtEmprestimo = null;
    disponivel = true;
  }
}
