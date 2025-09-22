// lib/src/http/http_mixin.dart
import 'package:dio/dio.dart';

/// Configurações da API do app (você pode mover para .env depois).
class ApiConfig {
  static const baseUrl = 'https://viacep.com.br';
  static const connectSeconds = 10;
  static const receiveSeconds = 10;
}

/// Mixin para padronizar cliente HTTP e tratamento de erros.
mixin HttpClientMixin {
  Dio? _dio;

  Dio get dio {
    return _dio ??= Dio(
      BaseOptions(
        baseUrl: ApiConfig.baseUrl,
        connectTimeout: const Duration(seconds: ApiConfig.connectSeconds),
        receiveTimeout: const Duration(seconds: ApiConfig.receiveSeconds),
      ),
    );
  }

  /// GET genérico que já retorna JSON tipado via [parse].
  Future<T> getJson<T>(
    String path, {
    Map<String, dynamic>? query,
    T Function(dynamic json)? parse,
  }) async {
    try {
      final res = await dio.get(path, queryParameters: query);
      final data = res.data;
      if (parse != null) return parse(data);
      return data as T;
    } on DioError catch (e) {
      throw Exception(_friendlyMessage(e));
    }
  }

  String _friendlyMessage(DioError e) {
    if (e.type == DioErrorType.connectionTimeout ||
        e.type == DioErrorType.receiveTimeout) {
      return 'Tempo de conexão excedido. Tente novamente.';
    }
    if (e.response != null) {
      return 'Erro ${e.response?.statusCode}: ${e.response?.statusMessage ?? 'Falha na requisição.'}';
    }
    return 'Falha de rede. Verifique sua conexão.';
  }
}
