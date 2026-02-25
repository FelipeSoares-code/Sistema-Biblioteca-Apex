public with sharing class Livro extends ItensBiblioteca {
  public Livro(Id id, String titulo, String autor, Integer anoLancamento) {
    this.id = id;
    this.titulo = titulo;
    this.autor = autor;
    this.anoLancamento = anoLancamento;
    disponivel = true;
  }

  public override Date prazoDevolucao() {
    return Date.today().addDays(30);
  }

  public Livro() {
  }
}
