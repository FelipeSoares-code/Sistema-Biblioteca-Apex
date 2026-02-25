public with sharing class Endereco {
  private String rua;
  private String numero;
  private String bairro;
  private String cidade;
  private String uf;
  private String cep;
  private String complemento;

  private ufValida(String uf) {
    List<String> ufsValidas = new List<String>{
      'AC',
      'AL',
      'AP',
      'AM',
      'BA',
      'CE',
      'DF',
      'ES',
      'GO',
      'MA',
      'MT',
      'MS',
      'MG',
      'PA',
      'PB',
      'PR',
      'PE',
      'PI',
      'RJ',
      'RN',
      'RS',
      'RO',
      'RR',
      'SC',
      'SP',
      'SE',
      'TO'
    };
    return ufsValidas.contains(uf?.toUpperCase());
  }

  public String getRua() {
    return rua;
  }

  public void setRua(String rua) {
    this.rua = rua;
  }

  public String getNumero() {
    return numero;
  }

  public void setNumero(String numero) {
    this.numero = numero;
  }

  public String getBairro() {
    return bairro;
  }

  public void setBairro(String bairro) {
    this.bairro = bairro;
  }

  public String getCidade() {
    return cidade;
  }

  public void setCidade(String cidade) {
    this.cidade = cidade;
  }

  public String getUf() {
    return uf;
  }

  public void setUf(String uf) {
    if (ufValida(uf)) {
      this.uf = uf;
    } else {
      throw new UfInvalidaException('UF invalida');
    }
  }

  public String getComplemento() {
    return complemento;
  }

  public void setComplemento(String complemento) {
    this.complemento = complemento;
  }

  public String getCep() {
    return cep;
  }

  public void setCep(String cep) {
    this.cep = cep;
  }

  public Endereco() {
  }
  public Endereco(
    String rua,
    String numero,
    String bairro,
    String cidade,
    String uf,
    String complemento,
    String cep
  ) {
    this.rua = rua;
    this.numero = numero;
    this.bairro = bairro;
    this.cidade = cidade;
    this.uf = uf;
    this.complemento = complemento;
    this.cep = cep;
  }

  public Endereco(
    String rua,
    String numero,
    String bairro,
    String cidade,
    String uf,
    String cep
  ) {
    this.rua = rua;
    this.numero = numero;
    this.bairro = bairro;
    this.cidade = cidade;
    this.uf = uf;
    this.cep = cep;
  }
}
