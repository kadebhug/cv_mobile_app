import 'package:equatable/equatable.dart';

class Project extends Equatable {
  final String id;
  final String resumeId;
  final String name;
  final String description;
  final String technologies;
  final String? url;
  final DateTime startDate;
  final DateTime? endDate;
  final bool isCurrent;
  final int orderIndex;

  const Project({
    required this.id,
    required this.resumeId,
    required this.name,
    required this.description,
    required this.technologies,
    this.url,
    required this.startDate,
    this.endDate,
    this.isCurrent = false,
    required this.orderIndex,
  });

  factory Project.fromMap(Map<String, dynamic> map) {
    return Project(
      id: map['id'] ?? '',
      resumeId: map['resumeId'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      technologies: map['technologies'] ?? '',
      url: map['url'],
      startDate: DateTime.parse(map['startDate']),
      endDate: map['endDate'] != null ? DateTime.parse(map['endDate']) : null,
      isCurrent: map['isCurrent'] ?? false,
      orderIndex: map['orderIndex'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'resumeId': resumeId,
      'name': name,
      'description': description,
      'technologies': technologies,
      'url': url,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'isCurrent': isCurrent,
      'orderIndex': orderIndex,
    };
  }

  String get duration {
    if (isCurrent) {
      return '${startDate.year} - Present';
    } else if (endDate != null) {
      return '${startDate.year} - ${endDate!.year}';
    }
    return '${startDate.year}';
  }

  List<String> get technologyList => technologies.split(',').map((e) => e.trim()).toList();

  Project copyWith({
    String? id,
    String? resumeId,
    String? name,
    String? description,
    String? technologies,
    String? url,
    DateTime? startDate,
    DateTime? endDate,
    bool? isCurrent,
    int? orderIndex,
  }) {
    return Project(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      name: name ?? this.name,
      description: description ?? this.description,
      technologies: technologies ?? this.technologies,
      url: url ?? this.url,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isCurrent: isCurrent ?? this.isCurrent,
      orderIndex: orderIndex ?? this.orderIndex,
    );
  }

  @override
  List<Object?> get props => [
        id,
        resumeId,
        name,
        description,
        technologies,
        url,
        startDate,
        endDate,
        isCurrent,
        orderIndex,
      ];

  @override
  String toString() {
    return 'Project(id: $id, resumeId: $resumeId, name: $name, description: $description, technologies: $technologies, url: $url, startDate: $startDate, endDate: $endDate, isCurrent: $isCurrent, orderIndex: $orderIndex)';
  }
} 