class Pergunta {
  final String nomePais;
  final String bandeiraUrl;
  final String siglaCorreta;
  final List<String> opcoes;

  Pergunta({
    required this.nomePais,
    required this.bandeiraUrl,
    required this.siglaCorreta,
    required this.opcoes,
  });
}
