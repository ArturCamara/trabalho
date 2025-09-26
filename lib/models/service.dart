class Service {
  final String id;
  final String clientName;
  final String serviceType;
  final String scheduledDate;
  final String status;
  final String address;

  Service({
    required this.id,
    required this.clientName,
    required this.serviceType,
    required this.scheduledDate,
    required this.status,
    required this.address,
  });

  factory Service.fromJson(Map<String, dynamic> json) {
    // CORREÇÃO CRÍTICA: Resiliência para ler tanto 'camelCase' (padrão MockAPI)
    // quanto 'snake_case' (padrão antigo), e adicionando tratamento de nulo ('?? ''').
    return Service(
      id: json['id']?.toString() ?? '',

      // Padronizando a leitura
      clientName: json['clientName'] ?? json['client_name'] ?? 'Nome Desconhecido',
      serviceType: json['serviceType'] ?? json['service_type'] ?? 'Tipo Desconhecido',
      scheduledDate: json['scheduledDate'] ?? json['scheduled_date'] ?? 'Data Desconhecida',
      status: json['status'] ?? 'Status Desconhecido',
      address: json['address'] ?? 'Endereço Desconhecido',
    );
  }

  Map<String, dynamic> toJson() {
    // CORREÇÃO: Envio de dados (POST/PUT) padronizado para 'camelCase'
    // para ser consistente com o que a nova API está esperando.
    return {
      'clientName': clientName,
      'serviceType': serviceType,
      'scheduledDate': scheduledDate,
      'status': status,
      'address': address,
    };
  }
}