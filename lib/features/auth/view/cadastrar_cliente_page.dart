import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class CadastrarClientePage extends StatefulWidget {
  const CadastrarClientePage({super.key});

  @override
  State<CadastrarClientePage> createState() => _CadastrarClientePageState();
}

class _CadastrarClientePageState extends State<CadastrarClientePage> {
  final Color corPrimaria = const Color(0xFF480404);
  final Color corFundo = const Color(0xFFF9F9F9);
  final Color corBotao = const Color(0xFFB70000);

  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  // Controladores dos campos de texto
  final TextEditingController razaoController = TextEditingController();
  final TextEditingController fantasiaController = TextEditingController();
  final TextEditingController cnpjController = TextEditingController();
  final TextEditingController enderecoController = TextEditingController();
  final TextEditingController cepController = TextEditingController();
  final TextEditingController cidadeController = TextEditingController();
  final TextEditingController telefoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  String estadoSelecionado = 'MG';
  final List<String> estados = ['MG', 'SP', 'RJ', 'ES', 'PR', 'SC', 'RS', 'GO', 'MT', 'MS', 'DF'];

  @override
  void dispose() {
    razaoController.dispose();
    fantasiaController.dispose();
    cnpjController.dispose();
    enderecoController.dispose();
    cepController.dispose();
    cidadeController.dispose();
    telefoneController.dispose();
    emailController.dispose();
    super.dispose();
  }

  // Função para salvar o cliente no Firebase
  Future<void> _salvarCliente() async {
    if (!_formKey.currentState!.validate()) {
      return; // Trava se os campos obrigatórios não estiverem preenchidos
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final String? vendedorId = FirebaseAuth.instance.currentUser?.uid;
      if (vendedorId == null) throw Exception("Vendedor não autenticado.");

      await FirebaseFirestore.instance.collection('clientes').add({
        'vendedorId': vendedorId,
        'razaoSocial': razaoController.text.trim(),
        'nomeFantasia': fantasiaController.text.trim(),
        'cnpjCpf': cnpjController.text.trim(),
        'rua': enderecoController.text.trim(),
        'cep': cepController.text.trim(),
        'cidade': cidadeController.text.trim(),
        'uf': estadoSelecionado,
        'telefone': telefoneController.text.trim(),
        'email': emailController.text.trim(),
        'pedidos': 0, 
        'status': 'Ativo', 
        'criadoEm': FieldValue.serverTimestamp(),
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Cliente cadastrado com sucesso!'), backgroundColor: Colors.green),
        );
        Navigator.pop(context); 
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao cadastrar: $e'), backgroundColor: Colors.redAccent),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: corFundo,
      // CABEÇALHO - APP BAR
      appBar: AppBar(
        backgroundColor: corPrimaria,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Image.asset(
          "assets/images/logo_IMMA.png",
          height: 40,
          errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.local_shipping, size: 36, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // TÍTULO DA PÁGINA
              const Text('Cadastrar Cliente', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black87)),
              const SizedBox(height: 4),
              const Text('Preencha os dados abaixo para cadastrar um novo cliente.', style: TextStyle(fontSize: 14, color: Colors.black54)),
              const SizedBox(height: 32),

              _buildSectionHeader(Icons.storefront, 'Dados da empresa', 'Informe os dados principais do seu cliente.'),
              const SizedBox(height: 16),
              _buildCustomTextField(label: 'Razão Social', hint: 'Ex.: Café e Laticínios Bom Sabor Ltda.', controller: razaoController, isRequired: true),
              _buildCustomTextField(label: 'Nome Fantasia', hint: 'Ex.: Bom Sabor', controller: fantasiaController),
              _buildCustomTextField(label: 'CNPJ / CPF', hint: 'Ex.: 12.345.678/0001-90', controller: cnpjController, isRequired: true, suffixIcon: Icons.badge_outlined, keyboardType: TextInputType.number),
              
              const Divider(height: 40, color: Colors.black12),

              _buildSectionHeader(Icons.location_on_outlined, 'Endereço', 'Informe o endereço completo do cliente.'),
              const SizedBox(height: 16),
              
              _buildCustomTextField(
                label: 'Endereço Completo', 
                hint: 'Ex.: Rua das Flores, 123 - Centro', 
                controller: enderecoController, 
                isRequired: true,
              ),
              Row(
                children: [
                  Expanded(flex: 2, child: _buildCustomTextField(label: 'CEP', hint: 'Ex.: 12345-678', controller: cepController, isRequired: true, keyboardType: TextInputType.number)),
                  const SizedBox(width: 12),
                  Expanded(flex: 2, child: _buildCustomTextField(label: 'Cidade', hint: 'Ex.: Itamogi', controller: cidadeController, isRequired: true)),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 1, 
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: const TextSpan(text: 'Estado', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black87), children: [TextSpan(text: ' *', style: TextStyle(color: Colors.red))]),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade300)),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: estadoSelecionado,
                              isExpanded: true,
                              icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black54),
                              items: estados.map((String valor) {
                                return DropdownMenuItem<String>(value: valor, child: Text(valor, style: const TextStyle(fontSize: 14)));
                              }).toList(),
                              onChanged: (novoValor) {
                                setState(() {
                                  if (novoValor != null) estadoSelecionado = novoValor;
                                });
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 16), 
                      ],
                    )
                  ),
                ],
              ),

              const Divider(height: 24, color: Colors.black12),


              _buildSectionHeader(Icons.phone_in_talk_outlined, 'Contato', 'Informe os dados de contato do cliente.'),
              const SizedBox(height: 16),
              _buildCustomTextField(label: 'Telefone', hint: 'Ex.: (35) 99999-9999', controller: telefoneController, isRequired: true, suffixIcon: Icons.chat_outlined, keyboardType: TextInputType.phone),
              _buildCustomTextField(label: 'E-mail', hint: 'Ex.: contato@cliente.com.br', controller: emailController, suffixIcon: Icons.email_outlined, keyboardType: TextInputType.emailAddress),

              const SizedBox(height: 16),

              // (Campos Obrigatórios)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: const Color(0xFFFFF5F5), borderRadius: BorderRadius.circular(12)),
                child: Row(
                  children: [
                    Icon(Icons.info_outline, color: corBotao, size: 24),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Campos obrigatórios', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.black87)),
                          SizedBox(height: 2),
                          Text('Os campos com * são obrigatórios para o cadastro.', style: TextStyle(fontSize: 12, color: Colors.black54)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // BOTÃO FINALIZAR CADASTRO 
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: corBotao,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)), // Formato de Pílula
                    elevation: 4,
                  ),
                  onPressed: _isLoading ? null : _salvarCliente,
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Finalizar Cadastro', style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildSectionHeader(IconData icon, String titulo, String subtitulo) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: const BoxDecoration(color: Color(0xFFFFF5F5), borderRadius: BorderRadius.all(Radius.circular(12))),
          child: Icon(icon, color: Color(0xFFB70000), size: 24),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(titulo, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
              Text(subtitulo, style: const TextStyle(fontSize: 12, color: Colors.black54)),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildCustomTextField({
    required String label,
    required String hint,
    required TextEditingController controller,
    bool isRequired = false,
    IconData? suffixIcon,
    Widget? suffixWidget,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              text: label,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black87),
              children: [
                if (isRequired) const TextSpan(text: ' *', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            validator: isRequired ? (value) => value == null || value.trim().isEmpty ? 'Campo obrigatório' : null : null,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(fontSize: 14, color: Colors.black38),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: corBotao, width: 2)),
              suffixIcon: suffixWidget ?? (suffixIcon != null ? Icon(suffixIcon, color: Colors.black45) : null),
            ),
          ),
        ],
      ),
    );
  }
}