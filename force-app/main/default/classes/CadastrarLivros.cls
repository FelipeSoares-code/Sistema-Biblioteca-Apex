public with sharing class CadastrarLivros {
    private List<Livro> livros = new List<Livro>();

    public getLivros() {return livros;}

    public addLivro(Id idLivro, String titulo, String autor, Integer anoLancamento) {
        livros.add(new Livro(idLivro, titulo, autor, anoLancamento));
    }

    public CadastrarLivros() {}
}