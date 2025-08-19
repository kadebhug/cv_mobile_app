import 'package:equatable/equatable.dart';

class Experience extends Equatable {
  final String id;
  final String resumeId;
  final String companyName;
  final String jobTitle;
  final String location;
  final DateTime startDate;
  final DateTime? endDate;
  final bool isCurrent;
  final String description;
  final int orderIndex;

  const Experience({
    required this.id,
    required this.resumeId,
    required this.companyName,
    required this.jobTitle,
    required this.location,
    required this.startDate,
    this.endDate,
    this.isCurrent = false,
    required this.description,
    required this.orderIndex,
  });

  factory Experience.fromMap(Map<String, dynamic> map) {
    return Experience(
      id: map['id'] ?? '',
      resumeId: map['resumeId'] ?? '',
      companyName: map['companyName'] ?? '',
      jobTitle: map['jobTitle'] ?? '',
      location: map['location'] ?? '',
      startDate: DateTime.parse(map['startDate']),
      endDate: map['endDate'] != null ? DateTime.parse(map['endDate']) : null,
      isCurrent: map['isCurrent'] ?? false,
      description: map['description'] ?? '',
      orderIndex: map['orderIndex'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'resumeId': resumeId,
      'companyName': companyName,
      'jobTitle': jobTitle,
      'location': location,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'isCurrent': isCurrent,
      'description': description,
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

  Experience copyWith({
    String? id,
    String? resumeId,
    String? companyName,
    String? jobTitle,
    String? location,
    DateTime? startDate,
    DateTime? endDate,
    bool? isCurrent,
    String? description,
    int? orderIndex,
  }) {
    return Experience(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      companyName: companyName ?? this.companyName,
      jobTitle: jobTitle ?? this.jobTitle,
      location: location ?? this.location,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isCurrent: isCurrent ?? this.isCurrent,
      description: description ?? this.description,
      orderIndex: orderIndex ?? this.orderIndex,
    );
  }

  @override
  List<Object?> get props => [
        id,
        resumeId,
        companyName,
        jobTitle,
        location,
        startDate,
        endDate,
        isCurrent,
        description,
        orderIndex,
      ];

  @override
  String toString() {
    return 'Experience(id: $id, resumeId: $resumeId, companyName: $companyName, jobTitle: $jobTitle, location: $location, startDate: $startDate, endDate: $endDate, isCurrent: $isCurrent, description: $description, orderIndex: $orderIndex)';
  }
} 