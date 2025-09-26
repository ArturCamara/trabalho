import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/service.dart';
import '../services/service_api.dart';
import '../routes.dart';
import 'serviceFormPage.dart';
import 'mapsPage.dart';

class ServiceListPage extends StatefulWidget {
  const ServiceListPage({super.key});

  @override
  State<ServiceListPage> createState() => _ServiceListPageState();
}

class _ServiceListPageState extends State<ServiceListPage> {
  final ServiceApi _serviceApi = ServiceApi();
  late Future<List<Service>> _services;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _refreshServices();
    _searchController.addListener(_filterServices);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _refreshServices() {
    setState(() {
      _services = _serviceApi.getServices();
    });
  }

  void _filterServices() {
    // A lógica aqui usa as propriedades Dart (camelCase), que é o correto.
    setState(() {
      _services = _serviceApi.getServices().then((allServices) {
        if (_searchController.text.isEmpty) {
          return allServices;
        } else {
          final query = _searchController.text.toLowerCase();
          return allServices.where((service) {
            return service.clientName.toLowerCase().contains(query) ||
                service.serviceType.toLowerCase().contains(query);
          }).toList();
        }
      });
    });
  }

  void _deleteService(String id) async {
    try {
      await _serviceApi.deleteService(id);
      _refreshServices();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Serviço removido com sucesso')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao remover o serviço: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ordens de Serviço'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshServices,
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Pesquisar por cliente ou tipo de serviço...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Theme.of(context).colorScheme.surfaceVariant,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                  },
                )
                    : null,
              ),
            ),
          ),
        ),
      ),
      body: FutureBuilder<List<Service>>(
        future: _services,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Erro: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Nenhum serviço encontrado.'));
          } else {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final service = snapshot.data![index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    // Uso correto das propriedades do Dart
                    title: Text(service.clientName),
                    subtitle: Text('${service.serviceType} - ${service.scheduledDate}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.location_on, color: Colors.blue),
                          onPressed: () {
                            Navigator.of(context).pushNamed(AppRoutes.maps, arguments: service.address);
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.indigo),
                          onPressed: () async {
                            final result = await Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => ServiceFormPage(service: service),
                              ),
                            );
                            if (result == true) {
                              _refreshServices();
                            }
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteService(service.id),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => const ServiceFormPage(),
            ),
          );
          if (result == true) {
            _refreshServices();
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}