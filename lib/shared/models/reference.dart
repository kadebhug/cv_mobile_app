import 'package:equatable/equatable.dart';

class Reference extends Equatable {
  final String id;
  final String resumeId;
  final String name;
  final String position;
  final String company;
  final String email;
  final String phone;
  final int orderIndex;

  const Reference({
    required this.id,
    required this.resumeId,
    required this.name,
    required this.position,
    required this.company,
    required this.email,
    required this.phone,
    required this.orderIndex,
  });

  factory Reference.fromMap(Map<String, dynamic> map) {
    return Reference(
      id: map['id'] ?? '',
      resumeId: map['resumeId'] ?? '',
      name: map['name'] ?? '',
      position: map['position'] ?? '',
      company: map['company'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      orderIndex: map['orderIndex'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'resumeId': resumeId,
      'name': name,
      'position': position,
      'company': company,
      'email': email,
      'phone': phone,
      'orderIndex': orderIndex,
    };
  }

  Reference copyWith({
    String? id,
    String? resumeId,
    String? name,
    String? position,
    String? company,
    String? email,
    String? phone,
    int? orderIndex,
  }) {
    return Reference(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      name: name ?? this.name,
      position: position ?? this.position,
      company: company ?? this.company,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      orderIndex: orderIndex ?? this.orderIndex,
    );
  }

  @override
  List<Object?> get props => [
        id,
        resumeId,
        name,
        position,
        company,
        email,
        phone,
        orderIndex,
      ];

  @override
  String toString() {
    return 'Reference(id: $id, resumeId: $resumeId, name: $name, position: $position, company: $company, email: $email, phone: $phone, orderIndex: $orderIndex)';
  }
} 