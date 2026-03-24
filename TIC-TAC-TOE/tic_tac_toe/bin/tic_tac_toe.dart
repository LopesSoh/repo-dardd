import 'dart:io';
import 'dart:math';

void main() {
  while (true) {
    int modo = menu();

    if (modo == 0) {
      print("Saindo...");
      break;
    }

    iniciarJogo(modo);
  }
}

// MENU
int menu() {
  print("\n==== JOGO DA VELHA ====");
  print("1 - Jogar contra o bot");
  print("2 - Dois jogadores");
  print("0 - Sair");

  int? opcao = int.tryParse(stdin.readLineSync() ?? "");

  if (opcao == null || opcao < 0 || opcao > 2) {
    print("Opção inválida");
    return menu();
  }

  return opcao;
}

// JOGO
void iniciarJogo(int modo) {
  List<List<String>> tabuleiro =
      List.generate(3, (_) => List.generate(3, (_) => " "));

  String jogadorAtual = "X";
  bool jogoAtivo = true;

  while (jogoAtivo) {
    mostrarTabuleiro(tabuleiro);

    // BOT
    if (modo == 1 && jogadorAtual == "O") {
      print("Bot está jogando...");
      sleep(Duration(seconds: 1));

      List<int> jogada = jogadaBot(tabuleiro);
      tabuleiro[jogada[0]][jogada[1]] = "O";

      print("Bot jogou em: ${jogada[0]} ${jogada[1]}");
    } else {
      // JOGADOR
      print("Jogador $jogadorAtual, escolha linha e coluna (0-2):");

      int? linha = int.tryParse(stdin.readLineSync() ?? "");
      int? coluna = int.tryParse(stdin.readLineSync() ?? "");

      if (!jogadaValida(tabuleiro, linha, coluna)) {
        print("Jogada inválida! Tente novamente.");
        continue;
      }

      tabuleiro[linha!][coluna!] = jogadorAtual;
    }

    // VERIFICAR RESULTADO
    if (verificarVitoria(tabuleiro, jogadorAtual)) {
      mostrarTabuleiro(tabuleiro);

      if (modo == 1 && jogadorAtual == "O") {
        print("Bot venceu");
      } else {
        print("Jogador $jogadorAtual venceu");
      }

      jogoAtivo = false;
    } else if (verificarEmpate(tabuleiro)) {
      mostrarTabuleiro(tabuleiro);
      print("Empate");
      jogoAtivo = false;
    } else {
      jogadorAtual = alternarJogador(jogadorAtual);
    }
  }
}

// MOSTRAR TABULEIRO
void mostrarTabuleiro(List<List<String>> tabuleiro) {
  print("");
  for (int i = 0; i < 3; i++) {
    print(" ${tabuleiro[i][0]} | ${tabuleiro[i][1]} | ${tabuleiro[i][2]} ");
    if (i < 2) print("-----------");
  }
  print("");
}

// VALIDAR JOGADA
bool jogadaValida(List<List<String>> tabuleiro, int? linha, int? coluna) {
  if (linha == null || coluna == null) return false;
  if (linha < 0 || linha > 2 || coluna < 0 || coluna > 2) return false;
  if (tabuleiro[linha][coluna] != " ") return false;
  return true;
}

// ALTERNAR JOGADOR
String alternarJogador(String jogador) {
  return jogador == "X" ? "O" : "X";
}

// VERIFICAR VITÓRIA
bool verificarVitoria(List<List<String>> t, String j) {
  for (int i = 0; i < 3; i++) {
    if (t[i][0] == j && t[i][1] == j && t[i][2] == j) return true;
    if (t[0][i] == j && t[1][i] == j && t[2][i] == j) return true;
  }

  if (t[0][0] == j && t[1][1] == j && t[2][2] == j) return true;
  if (t[0][2] == j && t[1][1] == j && t[2][0] == j) return true;

  return false;
}

// VERIFICAR EMPATE
bool verificarEmpate(List<List<String>> tabuleiro) {
  for (var linha in tabuleiro) {
    for (var celula in linha) {
      if (celula == " ") return false;
    }
  }
  return true;
}

// BOT ALEATÓRIO
List<int> jogadaBot(List<List<String>> tabuleiro) {
  Random random = Random();
  List<List<int>> livres = [];

  for (int i = 0; i < 3; i++) {
    for (int j = 0; j < 3; j++) {
      if (tabuleiro[i][j] == " ") {
        livres.add([i, j]);
      }
    }
  }

  return livres[random.nextInt(livres.length)];
}