import 'dart:io';

class Produto {
  String nome;
  int quantidade;
  double preco;

  Produto(this.nome, this.quantidade, this.preco);
}

void main(List<String> arguments) {
    List<Produto> estoque = [];

  while (true) {
    print("\n===== MENU =====");
    print("1 - Cadastrar Produto");
    print("2 - Listar Produtos");
    print("3 - Excluir Produto");
    print("4 - Adicionar/Remover Quantidade");
    print("5 - Sair");

    stdout.write("Escolha uma opção: ");
    String? opcao = stdin.readLineSync();

    switch (opcao) {
      case '1':
        cadastrarProduto(estoque);
        break;

      case '2':
        listarProdutos(estoque);
        break;

      case '3':
        excluirProduto(estoque);
        break;

      case '4':
        alterarQuantidade(estoque);
        break;

      case '5':
        print("Saindo...");
        return;

      default:
        print("Opção inválida!");
    }
  }
}

void cadastrarProduto(List<Produto> estoque) {
  stdout.write("Nome do produto: "); 
  String nome = stdin.readLineSync()!;

  stdout.write("Quantidade inicial: ");
  int quantidade = int.parse(stdin.readLineSync()!);

  stdout.write("Preço: ");
  double preco = double.parse(stdin.readLineSync()!);

  estoque.add(Produto(nome, quantidade, preco));
  print("Produto cadastrado com sucesso!");
}

void listarProdutos(List<Produto> estoque) {
  if (estoque.isEmpty) {
    print("Nenhum produto cadastrado.");
    return;
  }

  print("\n===== PRODUTOS =====");
  for (var produto in estoque) {
    print("-------------------------");
    print("Nome: ${produto.nome}");
    print("Quantidade: ${produto.quantidade}");
    print("Preço: R\$ ${produto.preco.toStringAsFixed(2)}");
  }
}

void excluirProduto(List<Produto> estoque) {
  stdout.write("Digite o nome do produto para excluir: ");
  String nome = stdin.readLineSync()!;

  estoque.removeWhere((produto) => produto.nome == nome);

  print("Produto removido (se existia).");
}

void alterarQuantidade(List<Produto> estoque) {
  stdout.write("Nome do produto: ");
  String nome = stdin.readLineSync()!;

  Produto? produto = estoque.firstWhere(
    (p) => p.nome == nome,
    orElse: () => Produto("", 0, 0),
  );

  if (produto.nome == "") {
    print("Produto não encontrado.");
    return;
  }

  stdout.write("Digite a quantidade (+ para adicionar / - para remover): ");
  int quantidade = int.parse(stdin.readLineSync()!);

  if (produto.quantidade + quantidade < 0) {
    print("Quantidade insuficiente em estoque.");
    return;
  }

  produto.quantidade += quantidade;

  print("Quantidade atualizada!");
}

