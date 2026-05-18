import 'package:flutter/material.dart';


class ProdutosPage extends StatefulWidget {
  const ProdutosPage({super.key});

  @override
  State<ProdutosPage> createState() => _ProdutosPageState();
}

class _ProdutosPageState extends State<ProdutosPage> {
  final Color corPrimaria = const Color(0xFF480404);
  String _termoBusca = '';

  // Lista mockada de produtos baseada no design do seu carrinho para testes
  final List<Map<String, dynamic>> _produtosMock = [
    {'codigo': '7891150061021', 'nome': 'Sabão em Pó OMO 800g', 'preco': 11.50, 'estoque': 150},
    {'codigo': '7897524391927', 'nome': 'Creme de Avelã Nutella 140g', 'preco': 4.25, 'estoque': 85},
    {'codigo': '7891000395461', 'nome': 'Caixa 20un Suflair 50g', 'preco': 99.00, 'estoque': 30},
    {'codigo': '7894561230001', 'nome': 'Óleo de Soja Liza 900ml', 'preco': 6.89, 'estoque': 200},
    {'codigo': '7894561230002', 'nome': 'Cerveja Heineken 330ml lata', 'preco': 5.50, 'estoque': 600},
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Filtra os produtos de acordo com a barra de pesquisa
    final produtosFiltrados = _produtosMock.where((produto) {
      final nome = produto['nome'].toString().toLowerCase();
      final codigo = produto['codigo'].toString();
      return nome.contains(_termoBusca) || codigo.contains(_termoBusca);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: corPrimaria,
        title: const Text('Produtos em Estoque', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Barra de pesquisa
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                onChanged: (valor) => setState(() => _termoBusca = valor.toLowerCase()),
                style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                decoration: InputDecoration(
                  hintText: 'Buscar por nome ou código...',
                  hintStyle: TextStyle(color: isDark ? Colors.grey.shade400 : Colors.black45),
                  prefixIcon: Icon(Icons.search, color: isDark ? Colors.grey.shade400 : Colors.black54),
                  filled: true,
                  fillColor: isDark ? Colors.grey.shade900 : Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: isDark ? Colors.grey.shade800 : Colors.grey.shade300),
                  ),
                ),
              ),
            ),
            
            // Lista de produtos
            Expanded(
              child: produtosFiltrados.isEmpty
                  ? Center(
                      child: Text('Nenhum produto encontrado.', 
                        style: TextStyle(color: isDark ? Colors.white54 : Colors.black54)),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      itemCount: produtosFiltrados.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: _buildProdutoCard(produtosFiltrados[index], isDark),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // Design do cartão de produto inspirado no seu protótipo
  Widget _buildProdutoCard(Map<String, dynamic> produto, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.grey.shade800 : Colors.grey.shade300),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: isDark ? Colors.grey.shade800 : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(Icons.inventory_2_outlined, color: isDark ? Colors.white70 : corPrimaria),
        ),
        title: Text(
          produto['nome'],
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              'Código: ${produto['codigo']}',
              style: TextStyle(color: isDark ? Colors.grey.shade400 : Colors.grey.shade600, fontSize: 12),
            ),
            const SizedBox(height: 4),
            Text(
              'Estoque disponível: ${produto['estoque']} un',
              style: const TextStyle(color: Colors.green, fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        trailing: Text(
          'R\$ ${produto['preco'].toStringAsFixed(2).replaceAll('.', ',')}',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
    );
  }
}