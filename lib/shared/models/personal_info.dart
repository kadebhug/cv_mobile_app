import 'package:equatable/equatable.dart';

class PersonalInfo extends Equatable {
  final String id;
  final String resumeId;
  final String firstName;
  final String lastName;
  final String? jobTitle;
  final String email;
  final String phone;
  final String address;
  final String city;
  final String state;
  final String zipCode;
  final String country;
  final String summary;
  final String? photoPath;
  final String? linkedinUrl;
  final String? websiteUrl;

  const PersonalInfo({
    required this.id,
    required this.resumeId,
    required this.firstName,
    required this.lastName,
    this.jobTitle,
    required this.email,
    required this.phone,
    required this.address,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.country,
    required this.summary,
    this.photoPath,
    this.linkedinUrl,
    this.websiteUrl,
  });

  factory PersonalInfo.fromMap(Map<String, dynamic> map) {
    return PersonalInfo(
      id: map['id'] ?? '',
      resumeId: map['resumeId'] ?? '',
      firstName: map['firstName'] ?? '',
      lastName: map['lastName'] ?? '',
      jobTitle: map['jobTitle'],
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      address: map['address'] ?? '',
      city: map['city'] ?? '',
      state: map['state'] ?? '',
      zipCode: map['zipCode'] ?? '',
      country: map['country'] ?? '',
      summary: map['summary'] ?? '',
      photoPath: map['photoPath'],
      linkedinUrl: map['linkedinUrl'],
      websiteUrl: map['websiteUrl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'resumeId': resumeId,
      'firstName': firstName,
      'lastName': lastName,
      'jobTitle': jobTitle,
      'email': email,
      'phone': phone,
      'address': address,
      'city': city,
      'state': state,
      'zipCode': zipCode,
      'country': country,
      'summary': summary,
      'photoPath': photoPath,
      'linkedinUrl': linkedinUrl,
      'websiteUrl': websiteUrl,
    };
  }

  String get fullName => '$firstName $lastName';

  PersonalInfo copyWith({
    String? id,
    String? resumeId,
    String? firstName,
    String? lastName,
    String? jobTitle,
    String? email,
    String? phone,
    String? address,
    String? city,
    String? state,
    String? zipCode,
    String? country,
    String? summary,
    String? photoPath,
    String? linkedinUrl,
    String? websiteUrl,
  }) {
    return PersonalInfo(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      jobTitle: jobTitle ?? this.jobTitle,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      zipCode: zipCode ?? this.zipCode,
      country: country ?? this.country,
      summary: summary ?? this.summary,
      photoPath: photoPath ?? this.photoPath,
      linkedinUrl: linkedinUrl ?? this.linkedinUrl,
      websiteUrl: websiteUrl ?? this.websiteUrl,
    );
  }

  @override
  List<Object?> get props => [
        id,
        resumeId,
        firstName,
        lastName,
        jobTitle,
        email,
        phone,
        address,
        city,
        state,
        zipCode,
        country,
        summary,
        photoPath,
        linkedinUrl,
        websiteUrl,
      ];

  @override
  String toString() {
    return 'PersonalInfo(id: $id, resumeId: $resumeId, firstName: $firstName, lastName: $lastName, jobTitle: $jobTitle, email: $email, phone: $phone, address: $address, city: $city, state: $state, zipCode: $zipCode, country: $country, summary: $summary, photoPath: $photoPath, linkedinUrl: $linkedinUrl, websiteUrl: $websiteUrl)';
  }
} 