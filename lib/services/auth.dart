import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class Auth {
  static const _usersKey = 'users';

  // Salva a lista de usuários no armazenamento local.
  static Future<void> _saveUsers(List<Map<String, String>> users) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = json.encode(users);
    await prefs.setString(_usersKey, jsonString);
  }

  // Carrega a lista de usuários do armazenamento local.
  static Future<List<Map<String, String>>> _getUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_usersKey);
    if (jsonString != null) {
      try {
        final List<dynamic> jsonList = json.decode(jsonString);
        // Itera e converte cada item para garantir o tipo correto
        return jsonList.map((item) {
          // Garante que as chaves e valores são String
          return Map<String, String>.from(item as Map);
        }).toList();
      } catch (e) {
        print('Erro ao decodificar JSON ao carregar usuários: $e');
        return [];
      }
    }
    return [];
  }

  // Método de registro
  static Future<bool> register(String username, String password) async {
    final users = await _getUsers();
    if (users.any((user) => user['username'] == username)) {
      return false; // Usuário já existe, falha no registro
    }
    users.add({'username': username, 'password': password});
    await _saveUsers(users);
    return true; // Registro bem-sucedido
  }

  // Método de login
  static Future<bool> login(String username, String password) async {
    final users = await _getUsers();
    final user = users.firstWhere(
          (user) => user['username'] == username && user['password'] == password,
      orElse: () => {},
    );
    return user.isNotEmpty;
  }
}