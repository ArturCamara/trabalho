import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/theme_provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  Future<void> _launchEmail() async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: 'arturcamara50@gmail.com', // Substitua pelo seu e-mail
      queryParameters: {
        'subject': 'Feedback do Aplicativo',
        'body': 'Olá, gostaria de deixar meu feedback sobre o aplicativo...'
      },
    );

    if (!await launchUrl(emailLaunchUri)) {
      throw 'Não foi possível lançar o e-mail.';
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Configurações'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ListTile(
              title: const Text('Alterar cor do tema'),
              trailing: CircleAvatar(
                backgroundColor: themeProvider.themeColor,
              ),
              onTap: () {
                _showColorPicker(context, themeProvider);
              },
            ),
            ListTile(
              leading: const Icon(Icons.email),
              title: const Text('Fale Conosco'),
              onTap: _launchEmail,
            ),
          ],
        ),
      ),
    );
  }

  void _showColorPicker(BuildContext context, ThemeProvider themeProvider) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Escolha uma cor'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                _buildColorOption(context, themeProvider, Colors.blue),
                _buildColorOption(context, themeProvider, Colors.green),
                _buildColorOption(context, themeProvider, Colors.red),
                _buildColorOption(context, themeProvider, Colors.orange),
                _buildColorOption(context, themeProvider, Colors.purple),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildColorOption(
      BuildContext context, ThemeProvider themeProvider, Color color) {
    return ListTile(
      leading: CircleAvatar(backgroundColor: color),
      title: Text(color.toString()),
      onTap: () {
        themeProvider.themeColor = color;
        Navigator.of(context).pop();
      },
    );
  }
}