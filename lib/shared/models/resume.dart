import 'package:equatable/equatable.dart';

class Resume extends Equatable {
  final String id;
  final String title;
  final String template;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isActive;

  const Resume({
    required this.id,
    required this.title,
    required this.template,
    required this.createdAt,
    required this.updatedAt,
    this.isActive = false,
  });

  factory Resume.fromMap(Map<String, dynamic> map) {
    return Resume(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      template: map['template'] ?? '',
      createdAt: DateTime.parse(map['createdAt']),
      updatedAt: DateTime.parse(map['updatedAt']),
      isActive: map['isActive'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'template': template,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isActive': isActive,
    };
  }

  Resume copyWith({
    String? id,
    String? title,
    String? template,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
  }) {
    return Resume(
      id: id ?? this.id,
      title: title ?? this.title,
      template: template ?? this.template,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  List<Object?> get props => [id, title, template, createdAt, updatedAt, isActive];

  @override
  String toString() {
    return 'Resume(id: $id, title: $title, template: $template, createdAt: $createdAt, updatedAt: $updatedAt, isActive: $isActive)';
  }
} 