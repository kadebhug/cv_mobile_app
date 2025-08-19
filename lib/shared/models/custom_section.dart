import 'package:equatable/equatable.dart';

class CustomSection extends Equatable {
  final String id;
  final String resumeId;
  final String title;
  final String content;
  final int orderIndex;

  const CustomSection({
    required this.id,
    required this.resumeId,
    required this.title,
    required this.content,
    required this.orderIndex,
  });

  factory CustomSection.fromMap(Map<String, dynamic> map) {
    return CustomSection(
      id: map['id'] ?? '',
      resumeId: map['resumeId'] ?? '',
      title: map['title'] ?? '',
      content: map['content'] ?? '',
      orderIndex: map['orderIndex'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'resumeId': resumeId,
      'title': title,
      'content': content,
      'orderIndex': orderIndex,
    };
  }

  CustomSection copyWith({
    String? id,
    String? resumeId,
    String? title,
    String? content,
    int? orderIndex,
  }) {
    return CustomSection(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      title: title ?? this.title,
      content: content ?? this.content,
      orderIndex: orderIndex ?? this.orderIndex,
    );
  }

  @override
  List<Object?> get props => [
        id,
        resumeId,
        title,
        content,
        orderIndex,
      ];

  @override
  String toString() {
    return 'CustomSection(id: $id, resumeId: $resumeId, title: $title, content: $content, orderIndex: $orderIndex)';
  }
} 