 import 'package:google_generative_ai/google_generative_ai.dart';

class AiService {
  // AQUI ESTÁ A VARIÁVEL DECLARADA:
  final String _apiKey = 'AIzaSyAwf3prAg-JYjMs72_YgJz4v23YauSwifc'; 

  Future<String> obterRecomendacao(String resumoDeVendas) async {
    try {
      // Configurando o modelo Gemini diretamente
      final model = GenerativeModel(
        model: 'gemini-1.5-flash',
        apiKey: _apiKey,
      );

      final prompt = '''
        Você é o "ADA", um assistente virtual de inteligência de vendas especialista em atacado da empresa IMMA Atacadista.
        Sua missão é analisar o resumo de vendas dos últimos 7 dias deste vendedor e fornecer um insight estratégico, direto e motivacional em no máximo 4 linhas.
        
        Com base nos dados fornecidos abaixo, sua recomendação DEVE conter obrigatoriamente:
        1. Um reconhecimento rápido do que deu certo (ex: cidade que mais comprou ou produto campeão de vendas).
        2. Um alerta claro sobre qual produto está "mais parado no estoque" (que teve a menor saída ou nenhuma venda).
        3. Uma sugestão de ação prática e motivacional para o vendedor focar em vender esse produto parado na rota de hoje.

        Regra: Seja direto, persuasivo e use um tom de parceria profissional. Não use formatações complexas.

        DADOS DE VENDAS DO VENDEDOR:
        $resumoDeVendas
      ''';

      // Enviando para a IA e aguardando a resposta
      final response = await model.generateContent([Content.text(prompt)]);

      print('\n=== REGISTRO DA CHAMADA (RELATÓRIO) ===');
      print('Tokens de Entrada (Prompt): ${response.usageMetadata?.promptTokenCount}');
      print('Tokens de Saída (Gerados): ${response.usageMetadata?.candidatesTokenCount}');
      print('Total de Tokens Consumidos: ${response.usageMetadata?.totalTokenCount}');
      print('=======================================\n');
      
      return response.text?.trim() ?? 'Nenhuma recomendação pôde ser gerada no momento. Boas vendas!';
      
    } catch (e) {
      // Se der erro real na API do Google, ele vai dedurar aqui
      print('=== ERRO DA API GEMINI: $e ===');
      return 'Não foi possível conectar ao assistente inteligente no momento. Tente novamente mais tarde.';
    }
  }
}