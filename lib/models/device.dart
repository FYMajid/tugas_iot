import 'package:flutter/material.dart';

class Device {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  bool isEnabled;
  final String status;
  final Color color;

  Device({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.isEnabled,
    required this.status,
    required this.color,
  });

  // Copy with method for immutability
  Device copyWith({
    String? id,
    String? name,
    String? description,
    IconData? icon,
    bool? isEnabled,
    String? status,
    Color? color,
  }) {
    return Device(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      isEnabled: isEnabled ?? this.isEnabled,
      status: status ?? this.status,
      color: color ?? this.color,
    );
  }
}
