import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/service.dart';
import '../services/service_api.dart';

class ServiceFormPage extends StatefulWidget {
  final Service? service;
  const ServiceFormPage({super.key, this.service});

  @override
  State<ServiceFormPage> createState() => _ServiceFormPageState();
}

class _ServiceFormPageState extends State<ServiceFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _clientNameController = TextEditingController();
  final _serviceTypeController = TextEditingController();
  final _scheduledDateController = TextEditingController();
  final _addressController = TextEditingController();

  final ServiceApi _serviceApi = ServiceApi();
  String? _selectedStatus; // Variável para o valor selecionado do status

  final List<String> _statusOptions = [
    'Em Andamento',
    'Concluído',
    'Agendado',
    'Cancelado',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.service != null) {
      _clientNameController.text = widget.service!.clientName;
      _serviceTypeController.text = widget.service!.serviceType;
      _scheduledDateController.text = widget.service!.scheduledDate;
      _addressController.text = widget.service!.address;
      _selectedStatus = widget.service!.status;
    }
  }

  @override
  void dispose() {
    _clientNameController.dispose();
    _serviceTypeController.dispose();
    _scheduledDateController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        _scheduledDateController.text = DateFormat('dd/MM/yyyy').format(picked);
      });
    }
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      final newService = Service(
        id: widget.service?.id ?? '',
        clientName: _clientNameController.text,
        serviceType: _serviceTypeController.text,
        scheduledDate: _scheduledDateController.text,
        status: _selectedStatus!, // Usando o status selecionado
        address: _addressController.text,
      );

      try {
        if (widget.service == null) {
          await _serviceApi.addService(newService);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Serviço cadastrado com sucesso!')),
          );
        } else {
          await _serviceApi.updateService(newService);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Serviço atualizado com sucesso!')),
          );
        }
        Navigator.of(context).pop(true); // Retorna 'true' para atualizar a lista
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao salvar o serviço: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.service == null ? 'Novo Serviço' : 'Editar Serviço'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _clientNameController,
                decoration: const InputDecoration(
                  labelText: 'Nome do Cliente',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Campo obrigatório';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _serviceTypeController,
                decoration: const InputDecoration(
                  labelText: 'Tipo de Serviço',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Campo obrigatório';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _scheduledDateController,
                decoration: InputDecoration(
                  labelText: 'Data Agendada',
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.calendar_today),
                    onPressed: () => _selectDate(context),
                  ),
                ),
                readOnly: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Campo obrigatório';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedStatus,
                hint: const Text('Selecione o Status'),
                decoration: const InputDecoration(
                  labelText: 'Status',
                  border: OutlineInputBorder(),
                ),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedStatus = newValue;
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Campo obrigatório';
                  }
                  return null;
                },
                items: _statusOptions
                    .map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _addressController,
                decoration: const InputDecoration(
                  labelText: 'Endereço',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Campo obrigatório';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _submitForm,
                child: Text(widget.service == null ? 'Salvar' : 'Atualizar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}