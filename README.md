# ⚽ QuizGame — Copa 2026

App mobile em **Flutter** feito para a atividade *"mobile atividade 1"* da
disciplina **Tecnologias Mobile** (Cesupa).

A cada pergunta o jogador vê a bandeira de um país e precisa adivinhar a
sigla correta entre 4 opções. A lista de países é a das **48 seleções
classificadas para a Copa do Mundo de 2026** (EUA, México e Canadá).

## Screenshots

| Início | Quiz | Resultado |
|---|---|---|
| ![Tela inicial](screenshots/home.png) | ![Tela do quiz](screenshots/quiz.png) | ![Tela de resultado](screenshots/resultado.png) |

## Como funciona

- 10 perguntas por rodada, sorteadas aleatoriamente entre os 48 países.
- Cada pergunta mostra a bandeira (carregada via [flagcdn.com](https://flagcdn.com))
  e 4 opções de sigla (1 correta + 3 erradas).
- Ao final, mostra quantas o jogador acertou e a porcentagem de aproveitamento.

## Estrutura do projeto

```
lib/
  main.dart                      # entry point + tema do app
  models/pergunta.dart           # modelo de uma pergunta do quiz
  data/paises.dart                # as 48 seleções da Copa 2026 (nome, sigla, bandeira)
  utils/gerador_quiz.dart         # sorteia os países e monta as opções
  screens/home_screen.dart        # tela inicial
  screens/quiz_screen.dart        # tela do quiz (bandeira + opções)
  screens/resultado_screen.dart   # tela de resultado final
```

> As bandeiras são carregadas pela internet (nenhum arquivo de imagem fica no
> projeto), então o celular/emulador precisa estar conectado.

## Como rodar

Pré-requisitos: [Flutter SDK](https://docs.flutter.dev/get-started/install)
instalado e um emulador Android (ou celular físico com depuração USB ativada).

```bash
git clone <url-do-repositorio>
cd copa
flutter pub get
flutter run
```

## Personalizar

- **Países**: edite `lib/data/paises.dart`.
- **Quantidade de perguntas**: em `quiz_screen.dart`, troque
  `gerarPerguntas(quantidade: 10)`.
- **Cores do tema**: em `lib/main.dart`, no `colorSchemeSeed`.

## Tecnologias

- [Flutter](https://flutter.dev) / Dart
- [flagcdn.com](https://flagcdn.com) para as imagens das bandeiras

---

Projeto acadêmico — Cesupa, turma CC6MA-2026.02.
