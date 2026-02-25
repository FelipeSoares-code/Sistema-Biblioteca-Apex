public with sharing class Dvd extends ItensBiblioteca {
  public Dvd() {
  }

  public Dvd(Id id, String titulo, String autor, Integer anoLancamento) {
    this.id = id;
    this.titulo = titulo;
    this.autor = autor;
    this.anoLancamento = anoLancamento;
    disponivel = true;
  }

  public override Date prazoDevolucao() {
    return Date.today().addDays(15);
  }
}
