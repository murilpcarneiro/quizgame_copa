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

## Configurando o ambiente (do zero)

Pra rodar este projeto você precisa de 3 ferramentas. Instale nesta ordem,
pelos sites oficiais:

### 1. Git
- Site oficial: [git-scm.com/download/win](https://git-scm.com/download/win)
- Baixe o instalador, rode com as opções padrão (next, next, next).

### 2. Android Studio (traz o Android SDK, o AVD Manager e o Java embutidos)
- Site oficial: [developer.android.com/studio](https://developer.android.com/studio)
- Guia oficial de instalação: [developer.android.com/studio/install](https://developer.android.com/studio/install)
- Depois de instalar, abra o Android Studio uma vez: na primeira execução ele
  mostra um assistente ("Setup Wizard") que baixa o Android SDK, as licenças
  e o `platform-tools` sozinho. Deixe ele terminar.
- Para testar num emulador: **Tools → Device Manager → Create Device**,
  escolha um aparelho (ex: Pixel 6) e uma imagem de sistema Android recente.
- Para testar num celular físico: ative "Opções do desenvolvedor" e
  "Depuração USB" no Android, e conecte por cabo.

### 3. Flutter SDK
- Site oficial: [docs.flutter.dev/get-started/install/windows](https://docs.flutter.dev/get-started/install/windows)
- Instalação manual (baixar o `.zip` do SDK): [docs.flutter.dev/install/manual](https://docs.flutter.dev/install/manual)
- Depois de extrair, adicione a pasta `flutter\bin` na variável de ambiente
  `PATH` do Windows (o próprio guia oficial explica o passo a passo).

### Conferindo se está tudo certo

Abra um terminal novo (importante: novo, pra ler o PATH atualizado) e rode:

```bash
flutter doctor
```

Ele lista o que falta configurar, se algo faltar. Rode `flutter doctor` de
novo depois de resolver cada item até tudo aparecer com ✓.

> **Nota**: o Android Studio já vem com um Java (JBR) embutido, então
> normalmente você não precisa instalar um JDK separado. Se o `flutter build`
> falhar com erro relacionado a `jlink`/`androidJdkImage` (incompatibilidade
> entre uma versão de Java muito nova e o Gradle), instale um JDK 17 pelo
> [Eclipse Adoptium](https://adoptium.net/) e aponte o Flutter pra ele com
> `flutter config --jdk-dir="<caminho-do-jdk-17>"`.

## Como rodar

```bash
git clone <url-do-repositorio>
cd copa
flutter pub get
flutter run
```

Escolha o emulador (já aberto) ou o celular conectado quando o comando pedir.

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
