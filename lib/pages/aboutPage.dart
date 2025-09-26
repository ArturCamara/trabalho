import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sobre'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(
                Icons.ac_unit,
                size: 80,
                color: Colors.indigo,
              ),
              const SizedBox(height: 20),
              const Text(
                'Bem-vindo à Tech',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              const Text(
                'Soluções inteligentes para o seu conforto.',
                style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              _buildSectionTitle('Nossa Missão'),
              const SizedBox(height: 8),
              const Text(
                'Nossa missão é fornecer excelência em serviços de climatização, garantindo ambientes mais saudáveis e confortáveis para nossos clientes. Com tecnologia de ponta e uma equipe dedicada, buscamos superar expectativas a cada serviço prestado.',
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 20),
              _buildSectionTitle('Nossos Valores'),
              const SizedBox(height: 8),
              _buildValueItem('Qualidade', 'Compromisso com o mais alto padrão em cada instalação e manutenção.'),
              _buildValueItem('Inovação', 'Utilizamos as melhores e mais recentes tecnologias do mercado para sua eficiência e economia.'),
              _buildValueItem('Confiança', 'Construímos relacionamentos duradouros através da transparência e do respeito.'),
              const SizedBox(height: 20),
              _buildSectionTitle('Sobre o App'),
              const SizedBox(height: 8),
              const Text(
                'Este aplicativo foi desenvolvido para otimizar a gestão de ordens de serviço, permitindo o cadastro, edição e visualização de todos os trabalhos em andamento, concluídos ou agendados.',
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 10),
              const Text(
                'Versão 1.0.0',
                style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              const Text(
                'Desenvolvido por Artur Câmara(203519), Carlos Gustavo(203601)',
                style: TextStyle(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildValueItem(String title, String description) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle_outline, size: 18, color: Colors.green),
          const SizedBox(width: 8),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(fontSize: 16, color: Colors.black),
                children: [
                  TextSpan(
                    text: '$title: ',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: description),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}