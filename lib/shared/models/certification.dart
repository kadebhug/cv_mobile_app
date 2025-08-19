import 'package:equatable/equatable.dart';

class Certification extends Equatable {
  final String id;
  final String resumeId;
  final String name;
  final String issuingOrganization;
  final DateTime issueDate;
  final DateTime? expiryDate;
  final String? credentialId;
  final String? url;
  final int orderIndex;

  const Certification({
    required this.id,
    required this.resumeId,
    required this.name,
    required this.issuingOrganization,
    required this.issueDate,
    this.expiryDate,
    this.credentialId,
    this.url,
    required this.orderIndex,
  });

  factory Certification.fromMap(Map<String, dynamic> map) {
    return Certification(
      id: map['id'] ?? '',
      resumeId: map['resumeId'] ?? '',
      name: map['name'] ?? '',
      issuingOrganization: map['issuingOrganization'] ?? '',
      issueDate: DateTime.parse(map['issueDate']),
      expiryDate: map['expiryDate'] != null ? DateTime.parse(map['expiryDate']) : null,
      credentialId: map['credentialId'],
      url: map['url'],
      orderIndex: map['orderIndex'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'resumeId': resumeId,
      'name': name,
      'issuingOrganization': issuingOrganization,
      'issueDate': issueDate.toIso8601String(),
      'expiryDate': expiryDate?.toIso8601String(),
      'credentialId': credentialId,
      'url': url,
      'orderIndex': orderIndex,
    };
  }

  bool get isExpired => expiryDate != null && expiryDate!.isBefore(DateTime.now());

  Certification copyWith({
    String? id,
    String? resumeId,
    String? name,
    String? issuingOrganization,
    DateTime? issueDate,
    DateTime? expiryDate,
    String? credentialId,
    String? url,
    int? orderIndex,
  }) {
    return Certification(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      name: name ?? this.name,
      issuingOrganization: issuingOrganization ?? this.issuingOrganization,
      issueDate: issueDate ?? this.issueDate,
      expiryDate: expiryDate ?? this.expiryDate,
      credentialId: credentialId ?? this.credentialId,
      url: url ?? this.url,
      orderIndex: orderIndex ?? this.orderIndex,
    );
  }

  @override
  List<Object?> get props => [
        id,
        resumeId,
        name,
        issuingOrganization,
        issueDate,
        expiryDate,
        credentialId,
        url,
        orderIndex,
      ];

  @override
  String toString() {
    return 'Certification(id: $id, resumeId: $resumeId, name: $name, issuingOrganization: $issuingOrganization, issueDate: $issueDate, expiryDate: $expiryDate, credentialId: $credentialId, url: $url, orderIndex: $orderIndex)';
  }
} 