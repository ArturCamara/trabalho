import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/service.dart';

class ServiceApi {
  // CORREÇÃO: URL base atualizada e sem a barra final
  final String _baseUrl = 'https://68d5cc7be29051d1c0af95ed.mockapi.io';

  Future<List<Service>> getServices() async {
    // Uso correto do endpoint
    final response = await http.get(Uri.parse('$_baseUrl/services'));

    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => Service.fromJson(json)).toList();
    } else {
      throw Exception('Falha ao carregar os serviços');
    }
  }

  Future<void> addService(Service service) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/services'),
      headers: {'Content-Type': 'application/json'},
      // service.toJson() agora está padronizado para camelCase
      body: json.encode(service.toJson()),
    );

    if (response.statusCode != 201) {
      throw Exception('Falha ao adicionar o serviço');
    }
  }

  Future<void> updateService(Service service) async {
    final response = await http.put(
      Uri.parse('$_baseUrl/services/${service.id}'),
      headers: {'Content-Type': 'application/json'},
      // service.toJson() agora está padronizado para camelCase
      body: json.encode(service.toJson()),
    );

    if (response.statusCode != 200) {
      throw Exception('Falha ao atualizar o serviço');
    }
  }

  Future<void> deleteService(String id) async {
    final response = await http.delete(Uri.parse('$_baseUrl/services/$id'));

    if (response.statusCode != 200) {
      throw Exception('Falha ao remover o serviço');
    }
  }
}