import 'package:flutter/material.dart';

import '../models/pergunta.dart';
import '../utils/gerador_quiz.dart';
import 'resultado_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late final List<Pergunta> perguntas;
  int indiceAtual = 0;
  int acertos = 0;
  String? opcaoSelecionada;
  bool respondeu = false;

  @override
  void initState() {
    super.initState();
    perguntas = gerarPerguntas(quantidade: 10);
  }

  void responder(String opcao) {
    if (respondeu) return;

    setState(() {
      opcaoSelecionada = opcao;
      respondeu = true;
      if (opcao == perguntas[indiceAtual].siglaCorreta) {
        acertos++;
      }
    });

    Future.delayed(const Duration(milliseconds: 800), () {
      if (!mounted) return;
      if (indiceAtual < perguntas.length - 1) {
        setState(() {
          indiceAtual++;
          opcaoSelecionada = null;
          respondeu = false;
        });
      } else {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (_) => ResultadoScreen(
              acertos: acertos,
              total: perguntas.length,
            ),
          ),
        );
      }
    });
  }

  Color? corDoBotao(String opcao) {
    if (!respondeu) return null;
    final pergunta = perguntas[indiceAtual];
    if (opcao == pergunta.siglaCorreta) return Colors.green;
    if (opcao == opcaoSelecionada) return Colors.red;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final pergunta = perguntas[indiceAtual];

    return Scaffold(
      appBar: AppBar(
        title: Text('Pergunta ${indiceAtual + 1} de ${perguntas.length}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            LinearProgressIndicator(
              value: (indiceAtual + 1) / perguntas.length,
            ),
            const SizedBox(height: 32),
            const Text(
              'Qual a sigla deste país?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 24),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                pergunta.bandeiraUrl,
                height: 160,
                width: 240,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return const SizedBox(
                    height: 160,
                    child: Center(child: CircularProgressIndicator()),
                  );
                },
              ),
            ),
            const SizedBox(height: 40),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 2.4,
              children: pergunta.opcoes.map((opcao) {
                final cor = corDoBotao(opcao);
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: cor,
                    foregroundColor: cor != null ? Colors.white : null,
                  ),
                  onPressed: () => responder(opcao),
                  child: Text(opcao, style: const TextStyle(fontSize: 18)),
                );
              }).toList(),
            ),
            const Spacer(),
            Text('Acertos: $acertos'),
          ],
        ),
      ),
    );
  }
}
