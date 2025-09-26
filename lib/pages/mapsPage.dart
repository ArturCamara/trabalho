import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';

class MapsPage extends StatefulWidget {
  final String address;
  const MapsPage({super.key, required this.address});

  @override
  State<MapsPage> createState() => _MapsPageState();
}

class _MapsPageState extends State<MapsPage> {
  String _currentTechnicianLocationText = 'Aguardando localização do técnico...';
  String _errorMessage = '';

  // Coordenadas fixas da UPF (Origem da Rota)
  final double _upfLatitude = -28.2618;
  final double _upfLongitude = -52.4173;
  final String _upfAddressDisplay = "Universidade de Passo Fundo, BR-285, Passo Fundo - RS";

  @override
  void initState() {
    super.initState();
    _getTechnicianCurrentLocation();
  }

  Future<void> _getTechnicianCurrentLocation() async {
    setState(() {
      _errorMessage = '';
    });

    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() {
        _currentTechnicianLocationText = 'Serviço de localização desabilitado.';
        _errorMessage = 'Serviço de localização desabilitado. Por favor, ative-o para ver sua localização.';
      });
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() {
          _currentTechnicianLocationText = 'Permissão de localização negada.';
          _errorMessage = 'Permissão de localização negada para ver sua localização.';
        });
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() {
        _currentTechnicianLocationText = 'Permissão de localização negada permanentemente.';
        _errorMessage = 'Permissão de localização negada permanentemente. Habilite nas configurações do app.';
      });
      return;
    }

    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );
      setState(() {
        _currentTechnicianLocationText = 'Lat: ${position.latitude.toStringAsFixed(4)}, Lng: ${position.longitude.toStringAsFixed(4)}';
      });
    } catch (e) {
      setState(() {
        _currentTechnicianLocationText = 'Erro ao obter localização.';
        _errorMessage = 'Não foi possível obter a localização atual do técnico.';
      });
    }
  }

  // Método para abrir o Google Maps com a rota DA UPF ATÉ O ENDEREÇO DO CLIENTE
  Future<void> _launchRouteUpfToClient() async {
    final String originCoords = '$_upfLatitude,$_upfLongitude';
    final String destinationAddress = Uri.encodeComponent(widget.address);
    final Uri url = Uri.parse(
        'https://www.google.com/maps/dir/?api=1&origin=$originCoords&destination=$destinationAddress&travelmode=driving');

    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      _showSnackBar('Não foi possível abrir o mapa. Verifique se o Google Maps está instalado.');
    }
  }

  void _showSnackBar(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rota'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Localização do Técnico:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                _currentTechnicianLocationText,
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              if (_errorMessage.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    _errorMessage,
                    style: const TextStyle(color: Colors.red, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                ),
              const SizedBox(height: 20),
              const Text(
                'Local de Partida (Origem da Rota):',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                _upfAddressDisplay,
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              const Text(
                'Endereço do Cliente (Destino da Rota):',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                widget.address,
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                onPressed: _launchRouteUpfToClient,
                icon: const Icon(Icons.alt_route),
                label: const Text('Gerar Rota: UPF -> Cliente'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  textStyle: const TextStyle(fontSize: 18),
                ),
              ),
              if (_errorMessage.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 16.0),
                  child: Text(
                    _errorMessage,
                    style: const TextStyle(color: Colors.red, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}