import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  final String role;
  final String? gateId;
  final String? gateName;
  final String? complexId;
  final String? complexName;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.gateId,
    this.gateName,
    this.complexId,
    this.complexName,
    this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        email,
        role,
        gateId,
        gateName,
        complexId,
        complexName,
        createdAt,
        updatedAt,
      ];

  UserEntity copyWith({
    String? id,
    String? name,
    String? email,
    String? role,
    String? gateId,
    String? gateName,
    String? complexId,
    String? complexName,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      gateId: gateId ?? this.gateId,
      gateName: gateName ?? this.gateName,
      complexId: complexId ?? this.complexId,
      complexName: complexName ?? this.complexName,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role,
      'gate_id': gateId,
      'gate_name': gateName,
      'complex_id': complexId,
      'complex_name': complexName,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  factory UserEntity.fromJson(Map<String, dynamic> json) {
    return UserEntity(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      role: json['role'] as String,
      gateId: json['gate_id'] as String?,
      gateName: json['gate_name'] as String?,
      complexId: json['complex_id'] as String?,
      complexName: json['complex_name'] as String?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  bool get isAdmin => role == 'admin';
  bool get isManager => role == 'manager';
  bool get isGuard => role == 'guard';

  String get displayRole {
    switch (role) {
      case 'admin':
        return 'مدير النظام';
      case 'manager':
        return 'مدير المجمع';
      case 'guard':
        return 'حارس الأمن';
      default:
        return role;
    }
  }

  @override
  String toString() {
    return 'UserEntity(id: $id, name: $name, email: $email, role: $role, gateId: $gateId, gateName: $gateName, complexId: $complexId, complexName: $complexName)';
  }
}

