import '../../http/http_mixin.dart';

class ViaCepRepository with HttpClientMixin {
  // CEP direto
  Future<Map<String, dynamic>> getByCep(String cep) async {
    final clean = cep.replaceAll(RegExp(r'\D'), '');
    final data = await getJson<Map<String, dynamic>>('/ws/$clean/json/');
    // ViaCEP retorna {"erro": true} quando não encontra
    if (data['erro'] == true ||
        (data['cep'] == null || data['cep'].toString().trim().isEmpty)) {
      throw Exception('Busca não encontrada');
    }
    return data;
  }

  // Busca por endereço
  Future<List<Map<String, dynamic>>> searchByAddress({
    required String uf,
    required String city,
    required String street,
  }) async {
    final u = uf.trim().toUpperCase();
    final c = city.trim();
    final s = street.trim();

    final data = await getJson<dynamic>('/ws/$u/$c/$s/json/');

    if (data is List && data.isNotEmpty) {
      return data.cast<Map<String, dynamic>>();
    }
    // lista vazia ou resposta inválida => não encontrado
    throw Exception('Busca não encontrada');
  }
}
