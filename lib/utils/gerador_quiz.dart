import 'dart:math';

import '../data/paises.dart';
import '../models/pergunta.dart';

/// Gera uma lista de perguntas sorteando países e montando 4 opções
/// de sigla (1 correta + 3 erradas) para cada uma.
List<Pergunta> gerarPerguntas({int quantidade = 10}) {
  final random = Random();
  final total = quantidade > paisesCopa2026.length
      ? paisesCopa2026.length
      : quantidade;

  final paisesEmbaralhados = List<Pais>.from(paisesCopa2026)..shuffle(random);
  final selecionados = paisesEmbaralhados.take(total).toList();

  return selecionados.map((paisCorreto) {
    final outrosPaises = List<Pais>.from(paisesCopa2026)
      ..remove(paisCorreto)
      ..shuffle(random);
    final siglasErradas = outrosPaises.take(3).map((p) => p.sigla).toList();

    final opcoes = [paisCorreto.sigla, ...siglasErradas]..shuffle(random);

    return Pergunta(
      nomePais: paisCorreto.nome,
      bandeiraUrl: 'https://flagcdn.com/w320/${paisCorreto.codigoIso}.png',
      siglaCorreta: paisCorreto.sigla,
      opcoes: opcoes,
    );
  }).toList();
}
