
import 'package:flutter/material.dart';
import 'package:projeto02/app/routes/app_routes.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final Color corPrimaria = const Color(0xFF480404); 
  final Color corFundo = const Color(0xFFF9F9F9); 


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: corPrimaria, 
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/images/logo_IMMA.png",
                    height: 50,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.local_shipping, size: 40, color: Colors.white),
                  ),
                  Row(
                    children: [
                      _buildHeaderIcon(Icons.person_outline, 'Perfil', onTap: () {}),
                      const SizedBox(width: 16),
                      _buildHeaderIcon(Icons.notifications_none, 'Notificações', badge: '2', onTap: () {}),
                      const SizedBox(width: 16),
                      _buildHeaderIcon(Icons.settings_outlined, 'Configurações', onTap: () {
                        Navigator.pushReplacementNamed(context, AppRoutes.login);
                      }),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: corFundo,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: const TextSpan(
                          text: 'Olá, ',
                          style: TextStyle(fontSize: 24, color: Colors.black87),
                          children: [
                            TextSpan(
                              text: '[nome do vendedor]!',
                              style: TextStyle(fontWeight: FontWeight.w900, color: Colors.black),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      Row(
                        children: [
                          Icon(Icons.location_on_outlined, color: corPrimaria, size: 32),
                          const SizedBox(width: 12),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Rota de Hoje', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
                              Text('Cidade do dia', style: TextStyle(fontSize: 16, color: Colors.black54)),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // BANNER DE DESTAQUE
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF8B0000), Color(0xFF480404)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 4)),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.inventory_2_outlined, color: Colors.white, size: 32),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: const Text(
                                    'Seu atacado de confiança\npara o seu negócio crescer!',
                                    style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _buildBannerItem(Icons.local_offer_outlined, 'Preços\ncompetitivos'),
                                _buildBannerItem(Icons.local_shipping_outlined, 'Entrega\nrápida'),
                                _buildBannerItem(Icons.verified_outlined, 'Produtos de\nqualidade'),
                              ],
                            )
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),

                      // TÍTULO "Produtos em Estoque" COM BOTÃO "Ver todos"
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.inventory_2_outlined, color: corPrimaria, size: 28),
                              const SizedBox(width: 8),
                              const Text(
                                'Produtos em Estoque',
                                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: const Row(
                              children: [
                                Text('Ver todos', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black87)),
                                Icon(Icons.chevron_right, size: 16, color: Colors.black87),
                              ],
                            ),
                          )
                        ],
                      ),
                      const SizedBox(height: 16),

                      // GRID DE CATEGORIAS
                      GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 0.85,
                        children: [
                          _buildCategoriaCard('Alimentos', 'assets/images/alimentos.png'),
                          _buildCategoriaCard('Higiene & Limpeza', 'assets/images/higiene.png'),
                          _buildCategoriaCard('Utilidades &\nDiversos', 'assets/images/utilidades.png'),
                          _buildCategoriaCard('Bebidas', 'assets/images/bebidas.png'),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // CARDS DE PEDIDOS E METAS
                      Row(
                        children: [
                          Expanded(
                            child: _buildInfoCard(
                              'Pedidos Recentes',
                              '5 novos pedidos hoje\nR\$ 2.728,59',
                              Icons.receipt_long_outlined,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildInfoCard(
                              'Metas Mensais',
                              '72% concluído\nR\$ 25.693,29 de R\$ 40.500,00',
                              Icons.show_chart,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // BANNER DE RECOMENDAÇÃO POR IA
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF5F5),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xFFFFD6D6)),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.psychology_outlined, color: corPrimaria, size: 40),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Obter recomendação por IA', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                                  const SizedBox(height: 4),
                                  const Text('Receba sugestões personalizadas para aumentar suas vendas.', style: TextStyle(fontSize: 12, color: Colors.black54)),
                                  const SizedBox(height: 12),
                                  ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: corPrimaria,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                      minimumSize: const Size(0, 36),
                                    ),
                                    onPressed: () {},
                                    icon: const Text('Gerar recomendações', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                                    label: const Icon(Icons.auto_awesome, size: 16),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      
      bottomNavigationBar: Container(
        color: corFundo, 
        child: SafeArea(
          child: Container(
            margin: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: corPrimaria,
              borderRadius: BorderRadius.circular(40),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 4)),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildBottomNavItem(Icons.people_alt_outlined, 'Clientes', false, () {
                  Navigator.pushReplacementNamed(context, AppRoutes.clientes);
                }),
                _buildBottomNavItem(Icons.home, 'Início', true, () {}),
                _buildBottomNavItem(Icons.content_paste_outlined, 'Pedidos', false, () {
                  Navigator.pushReplacementNamed(context, AppRoutes.pedidos);
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderIcon(IconData icon, String label, {String? badge, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Icon(icon, color: Colors.white, size: 28),
              if (badge != null)
                Positioned(
                  right: -4,
                  top: -4,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      badge,
                      style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ),
                )
            ],
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildBannerItem(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70, size: 16),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 10)),
      ],
    );
  }

  Widget _buildCategoriaCard(String titulo, String imagePath) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 8, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Center(
              child: Image.asset(
                imagePath,
                errorBuilder: (context, error, stackTrace) =>
                    Icon(Icons.image_not_supported, color: Colors.grey.shade300, size: 50),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            titulo,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black87),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Ver produtos', style: TextStyle(fontSize: 11, color: Colors.black54)),
              Icon(Icons.chevron_right, size: 16, color: corPrimaria),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildInfoCard(String titulo, String subtitulo, IconData icone) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 8, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF5F5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icone, color: corPrimaria, size: 24),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(titulo, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.black87)),
                    const SizedBox(height: 4),
                    Text(subtitulo, style: const TextStyle(fontSize: 11, color: Colors.black54)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, size: 16, color: Colors.black54),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildBottomNavItem(IconData icone, String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icone, color: isSelected ? corPrimaria : Colors.white60, size: 28),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? corPrimaria : Colors.white60,
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            )
          ],
        ),
      ),
    );
  }
}