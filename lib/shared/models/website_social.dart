import 'package:equatable/equatable.dart';

class WebsiteSocial extends Equatable {
  final String id;
  final String resumeId;
  final String label;
  final String url;
  final int orderIndex;

  const WebsiteSocial({
    required this.id,
    required this.resumeId,
    required this.label,
    required this.url,
    required this.orderIndex,
  });

  factory WebsiteSocial.fromMap(Map<String, dynamic> map) {
    return WebsiteSocial(
      id: map['id'] ?? '',
      resumeId: map['resumeId'] ?? '',
      label: map['label'] ?? '',
      url: map['url'] ?? '',
      orderIndex: map['orderIndex'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'resumeId': resumeId,
      'label': label,
      'url': url,
      'orderIndex': orderIndex,
    };
  }

  WebsiteSocial copyWith({
    String? id,
    String? resumeId,
    String? label,
    String? url,
    int? orderIndex,
  }) {
    return WebsiteSocial(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      label: label ?? this.label,
      url: url ?? this.url,
      orderIndex: orderIndex ?? this.orderIndex,
    );
  }

  @override
  List<Object?> get props => [
        id,
        resumeId,
        label,
        url,
        orderIndex,
      ];

  @override
  String toString() {
    return 'WebsiteSocial(id: $id, resumeId: $resumeId, label: $label, url: $url, orderIndex: $orderIndex)';
  }
} 