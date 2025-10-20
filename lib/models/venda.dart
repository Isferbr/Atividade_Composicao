import 'cliente.dart';
import 'venda_item.dart';

class Venda {
  Cliente cliente;
  List<VendaItem> itens;

  Venda({required this.cliente, this.itens = const []});

  double get valorTotal {
    double total = 0;
    for (var item in itens) {
      total += item.total;
    }
    return total;
  }

  @override
  String toString() {
    String resumo = 'Cliente: ${cliente.nome}\n';
    resumo += 'CPF: ${cliente.cpf}\n';
    resumo += '\n--- Itens da Venda ---\n';

    for (var item in itens) {
      resumo +=
          '${item.produto.nome} - ${item.quantidade}x R\$${item.preco.toStringAsFixed(2)} = R\$${item.total.toStringAsFixed(2)}\n';
    }

    resumo += '\nValor Total: R\$${valorTotal.toStringAsFixed(2)}';
    return resumo;
  }
}
