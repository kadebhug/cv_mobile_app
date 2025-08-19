import 'package:equatable/equatable.dart';

class Course extends Equatable {
  final String id;
  final String resumeId;
  final String name;
  final String institution;
  final DateTime completionDate;
  final String? description;
  final String? certificateUrl;
  final int orderIndex;

  const Course({
    required this.id,
    required this.resumeId,
    required this.name,
    required this.institution,
    required this.completionDate,
    this.description,
    this.certificateUrl,
    required this.orderIndex,
  });

  factory Course.fromMap(Map<String, dynamic> map) {
    return Course(
      id: map['id'] ?? '',
      resumeId: map['resumeId'] ?? '',
      name: map['name'] ?? '',
      institution: map['institution'] ?? '',
      completionDate: DateTime.parse(map['completionDate']),
      description: map['description'],
      certificateUrl: map['certificateUrl'],
      orderIndex: map['orderIndex'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'resumeId': resumeId,
      'name': name,
      'institution': institution,
      'completionDate': completionDate.toIso8601String(),
      'description': description,
      'certificateUrl': certificateUrl,
      'orderIndex': orderIndex,
    };
  }

  Course copyWith({
    String? id,
    String? resumeId,
    String? name,
    String? institution,
    DateTime? completionDate,
    String? description,
    String? certificateUrl,
    int? orderIndex,
  }) {
    return Course(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      name: name ?? this.name,
      institution: institution ?? this.institution,
      completionDate: completionDate ?? this.completionDate,
      description: description ?? this.description,
      certificateUrl: certificateUrl ?? this.certificateUrl,
      orderIndex: orderIndex ?? this.orderIndex,
    );
  }

  @override
  List<Object?> get props => [
        id,
        resumeId,
        name,
        institution,
        completionDate,
        description,
        certificateUrl,
        orderIndex,
      ];

  @override
  String toString() {
    return 'Course(id: $id, resumeId: $resumeId, name: $name, institution: $institution, completionDate: $completionDate, description: $description, certificateUrl: $certificateUrl, orderIndex: $orderIndex)';
  }
} 