import 'models/cliente.dart';
import 'models/produto.dart';
import 'models/venda_item.dart';
import 'models/venda.dart';

void main() {
  var cliente = Cliente(nome: 'João Silva', cpf: 12345678900);

  var produto1 = Produto(
    codigo: 1,
    nome: 'Notebook',
    preco: 3500.00,
    desconto: 0.10,
  );
  var produto2 = Produto(codigo: 2, nome: 'Mouse', preco: 150.00);

  var item1 = VendaItem(produto: produto1, quantidade: 1);
  var item2 = VendaItem(produto: produto2, quantidade: 2);

  var venda = Venda(cliente: cliente, itens: [item1, item2]);

  print(venda);
}
