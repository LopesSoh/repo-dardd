import 'package:simulador_elevador/simulador_elevador.dart' as simulador_elevador;
import 'dart:io';
void main(List<String> arguments) {
  List<int> andares = List.generate(10, (index) => index + 1);
  int andaratual = 1;
  

  while(true){
    menuElevador();
    String? opcao = stdin.readLineSync();

    if (opcao == '1') {
      print("Digite o andar de destino:");
      int destino = int.parse(stdin.readLineSync()!);

      if (!andares.contains(destino)) {
        print("Andar inexistente");
      } else if (destino <= andaratual) {
        print("Você só pode ir  para um andar maior que o atual");
      } else {
        andaratual = subir_elevador(andares, andaratual, destino);
      }
    }

    else if( opcao =='2'){
      print("Digite o andar de destino:");
      int destino = int.parse(stdin.readLineSync()!);

      if (!andares.contains(destino)) {
        print("Andar inexistente");
      } else if (destino <= andaratual) {
        print("Você só pode ir para um andar menor que o atual");
      } else {
        andaratual = descer_elevador(andares, andaratual, destino);
      }
    }
  }
}

// Menu do simulador
void menuElevador() {
  print("\n=== ELEVADOR ===");
  print("1 - Subir");
  print("2 - Descer");
  print("3 - Ver andar atual");
  print("4 - Sair");
  print("Escolha uma opção:");
}

int subir_elevador(List<int> andares, int atual, int destino) {
  print("Subindo...");

  for (int andar in andares) {
    if (andar > atual && andar <= destino) {
      print("Andar atual: $andar");
    }
  }
  print(" Chegou no andar $destino");
  return destino;
}

int descer_elevador(List<int> andares, int atual, int destino) {
  print("descendo...");

  for (int andar in andares) {
    if (andar < atual && andar >= destino) {
      print("Andar atual: $andar");
    }
  }
  print(" Chegou no andar $destino");
  return destino;
}