import 'package:equatable/equatable.dart';

class Hobby extends Equatable {
  final String id;
  final String resumeId;
  final String name;
  final String description;
  final String category; // Sports, Arts, Technology, Travel, etc.
  final int orderIndex;

  const Hobby({
    required this.id,
    required this.resumeId,
    required this.name,
    required this.description,
    required this.category,
    required this.orderIndex,
  });

  factory Hobby.fromMap(Map<String, dynamic> map) {
    return Hobby(
      id: map['id'] ?? '',
      resumeId: map['resumeId'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      category: map['category'] ?? 'Other',
      orderIndex: map['orderIndex'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'resumeId': resumeId,
      'name': name,
      'description': description,
      'category': category,
      'orderIndex': orderIndex,
    };
  }

  Hobby copyWith({
    String? id,
    String? resumeId,
    String? name,
    String? description,
    String? category,
    int? orderIndex,
  }) {
    return Hobby(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      name: name ?? this.name,
      description: description ?? this.description,
      category: category ?? this.category,
      orderIndex: orderIndex ?? this.orderIndex,
    );
  }

  @override
  List<Object?> get props => [
        id,
        resumeId,
        name,
        description,
        category,
        orderIndex,
      ];

  @override
  String toString() {
    return 'Hobby(id: $id, resumeId: $resumeId, name: $name, description: $description, category: $category, orderIndex: $orderIndex)';
  }
} 