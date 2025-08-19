import 'package:equatable/equatable.dart';

class Education extends Equatable {
  final String id;
  final String resumeId;
  final String schoolName;
  final String degree;
  final String fieldOfStudy;
  final String location;
  final DateTime startDate;
  final DateTime? endDate;
  final bool isCurrent;
  final double? gpa;
  final String? honors;
  final int orderIndex;

  const Education({
    required this.id,
    required this.resumeId,
    required this.schoolName,
    required this.degree,
    required this.fieldOfStudy,
    required this.location,
    required this.startDate,
    this.endDate,
    this.isCurrent = false,
    this.gpa,
    this.honors,
    required this.orderIndex,
  });

  factory Education.fromMap(Map<String, dynamic> map) {
    return Education(
      id: map['id'] ?? '',
      resumeId: map['resumeId'] ?? '',
      schoolName: map['schoolName'] ?? '',
      degree: map['degree'] ?? '',
      fieldOfStudy: map['fieldOfStudy'] ?? '',
      location: map['location'] ?? '',
      startDate: DateTime.parse(map['startDate']),
      endDate: map['endDate'] != null ? DateTime.parse(map['endDate']) : null,
      isCurrent: map['isCurrent'] ?? false,
      gpa: map['gpa']?.toDouble(),
      honors: map['honors'],
      orderIndex: map['orderIndex'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'resumeId': resumeId,
      'schoolName': schoolName,
      'degree': degree,
      'fieldOfStudy': fieldOfStudy,
      'location': location,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'isCurrent': isCurrent,
      'gpa': gpa,
      'honors': honors,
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

  String get degreeWithField => '$degree in $fieldOfStudy';

  Education copyWith({
    String? id,
    String? resumeId,
    String? schoolName,
    String? degree,
    String? fieldOfStudy,
    String? location,
    DateTime? startDate,
    DateTime? endDate,
    bool? isCurrent,
    double? gpa,
    String? honors,
    int? orderIndex,
  }) {
    return Education(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      schoolName: schoolName ?? this.schoolName,
      degree: degree ?? this.degree,
      fieldOfStudy: fieldOfStudy ?? this.fieldOfStudy,
      location: location ?? this.location,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isCurrent: isCurrent ?? this.isCurrent,
      gpa: gpa ?? this.gpa,
      honors: honors ?? this.honors,
      orderIndex: orderIndex ?? this.orderIndex,
    );
  }

  @override
  List<Object?> get props => [
        id,
        resumeId,
        schoolName,
        degree,
        fieldOfStudy,
        location,
        startDate,
        endDate,
        isCurrent,
        gpa,
        honors,
        orderIndex,
      ];

  @override
  String toString() {
    return 'Education(id: $id, resumeId: $resumeId, schoolName: $schoolName, degree: $degree, fieldOfStudy: $fieldOfStudy, location: $location, startDate: $startDate, endDate: $endDate, isCurrent: $isCurrent, gpa: $gpa, honors: $honors, orderIndex: $orderIndex)';
  }
} 