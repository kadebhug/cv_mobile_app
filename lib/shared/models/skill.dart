import 'package:equatable/equatable.dart';

class Skill extends Equatable {
  final String id;
  final String resumeId;
  final String name;
  final String category;
  final int proficiencyLevel; // 1-5 scale
  final int orderIndex;

  const Skill({
    required this.id,
    required this.resumeId,
    required this.name,
    required this.category,
    this.proficiencyLevel = 3,
    required this.orderIndex,
  });

  factory Skill.fromMap(Map<String, dynamic> map) {
    return Skill(
      id: map['id'] ?? '',
      resumeId: map['resumeId'] ?? '',
      name: map['name'] ?? '',
      category: map['category'] ?? '',
      proficiencyLevel: map['proficiencyLevel'] ?? 3,
      orderIndex: map['orderIndex'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'resumeId': resumeId,
      'name': name,
      'category': category,
      'proficiencyLevel': proficiencyLevel,
      'orderIndex': orderIndex,
    };
  }

  String get proficiencyText {
    switch (proficiencyLevel) {
      case 1:
        return 'Beginner';
      case 2:
        return 'Elementary';
      case 3:
        return 'Intermediate';
      case 4:
        return 'Advanced';
      case 5:
        return 'Expert';
      default:
        return 'Intermediate';
    }
  }

  Skill copyWith({
    String? id,
    String? resumeId,
    String? name,
    String? category,
    int? proficiencyLevel,
    int? orderIndex,
  }) {
    return Skill(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      name: name ?? this.name,
      category: category ?? this.category,
      proficiencyLevel: proficiencyLevel ?? this.proficiencyLevel,
      orderIndex: orderIndex ?? this.orderIndex,
    );
  }

  @override
  List<Object?> get props => [
        id,
        resumeId,
        name,
        category,
        proficiencyLevel,
        orderIndex,
      ];

  @override
  String toString() {
    return 'Skill(id: $id, resumeId: $resumeId, name: $name, category: $category, proficiencyLevel: $proficiencyLevel, orderIndex: $orderIndex)';
  }
} 