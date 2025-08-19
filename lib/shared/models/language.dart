import 'package:equatable/equatable.dart';

class Language extends Equatable {
  final String id;
  final String resumeId;
  final String name;
  final String proficiency; // Basic, Intermediate, Advanced, Native
  final int orderIndex;

  const Language({
    required this.id,
    required this.resumeId,
    required this.name,
    required this.proficiency,
    required this.orderIndex,
  });

  factory Language.fromMap(Map<String, dynamic> map) {
    return Language(
      id: map['id'] ?? '',
      resumeId: map['resumeId'] ?? '',
      name: map['name'] ?? '',
      proficiency: map['proficiency'] ?? 'Intermediate',
      orderIndex: map['orderIndex'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'resumeId': resumeId,
      'name': name,
      'proficiency': proficiency,
      'orderIndex': orderIndex,
    };
  }

  Language copyWith({
    String? id,
    String? resumeId,
    String? name,
    String? proficiency,
    int? orderIndex,
  }) {
    return Language(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      name: name ?? this.name,
      proficiency: proficiency ?? this.proficiency,
      orderIndex: orderIndex ?? this.orderIndex,
    );
  }

  @override
  List<Object?> get props => [
        id,
        resumeId,
        name,
        proficiency,
        orderIndex,
      ];

  @override
  String toString() {
    return 'Language(id: $id, resumeId: $resumeId, name: $name, proficiency: $proficiency, orderIndex: $orderIndex)';
  }
} 