import 'dart:io';

class Tarefa {
  String titulo;
  String descricao;
  String urgencia;

  Tarefa(this.titulo, this.descricao, this.urgencia);
}

List<Tarefa> tarefas = [];

void main() {
  while (true) {
    mostrarMenu();
    String? opcao = stdin.readLineSync();

    switch (opcao) {
      case '1':
        incluirTarefa();
        break;
      case '2':
        listarTarefas();
        break;
      case '3':
        excluirTarefa();
        break;
      case '4':
        print("Saindo...");
        return;
      default:
        print("Opção inválida!");
    }
  }
}

void mostrarMenu() {
  print("\n=== Sistema de Gestão de Tarefas ===");
  print("1 - Incluir Tarefa");
  print("2 - Listar Todas as Tarefas");
  print("3 - Excluir Tarefa");
  print("4 - Sair");
  stdout.write("Escolha uma opção: ");
}

void incluirTarefa() {
  stdout.write("Título: ");
  String titulo = stdin.readLineSync()!;

  stdout.write("Descrição: ");
  String descricao = stdin.readLineSync()!;

  stdout.write("Grau de urgência (Baixa / Média / Alta): ");
  String urgencia = stdin.readLineSync()!;

  tarefas.add(Tarefa(titulo, descricao, urgencia));

  print("Tarefa adicionada com sucesso!");
}

void listarTarefas() {
  if (tarefas.isEmpty) {
    print("Nenhuma tarefa cadastrada.");
    return;
  }

  print("\n=== Lista de Tarefas ===");

  for (int i = 0; i < tarefas.length; i++) {
    print("\nID: $i");
    print("Título: ${tarefas[i].titulo}");
    print("Descrição: ${tarefas[i].descricao}");
    print("Urgência: ${tarefas[i].urgencia}");
  }
}

void excluirTarefa() {
  listarTarefas();

  if (tarefas.isEmpty) return;

  stdout.write("\nDigite o ID da tarefa para excluir: ");
  int? id = int.tryParse(stdin.readLineSync()!);

  if (id == null || id < 0 || id >= tarefas.length) {
    print("ID inválido!");
    return;
  }

  tarefas.removeAt(id);
  print("🗑️ Tarefa removida com sucesso!");
}