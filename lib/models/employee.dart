import 'package:flutter/material.dart';

enum EmploymentStatus { active, onLeave, resigned, probation }

enum Department { engineering, design, marketing, hr, finance, operations, sales }

extension EmploymentStatusX on EmploymentStatus {
  String get label => switch (this) {
        EmploymentStatus.active    => 'Active',
        EmploymentStatus.onLeave   => 'On Leave',
        EmploymentStatus.resigned  => 'Resigned',
        EmploymentStatus.probation => 'Probation',
      };

  Color get color => switch (this) {
        EmploymentStatus.active    => const Color(0xFF27AE60),
        EmploymentStatus.onLeave   => const Color(0xFFF39C12),
        EmploymentStatus.resigned  => const Color(0xFFE74C3C),
        EmploymentStatus.probation => const Color(0xFF2980B9),
      };

  Color get bgColor => color.withOpacity(0.12);
}

extension DepartmentX on Department {
  String get label => switch (this) {
        Department.engineering => 'Engineering',
        Department.design      => 'Design',
        Department.marketing   => 'Marketing',
        Department.hr          => 'Human Resources',
        Department.finance     => 'Finance',
        Department.operations  => 'Operations',
        Department.sales       => 'Sales',
      };

  IconData get icon => switch (this) {
        Department.engineering => Icons.code_rounded,
        Department.design      => Icons.palette_rounded,
        Department.marketing   => Icons.campaign_rounded,
        Department.hr          => Icons.people_rounded,
        Department.finance     => Icons.account_balance_rounded,
        Department.operations  => Icons.settings_rounded,
        Department.sales       => Icons.trending_up_rounded,
      };
}

class Employee {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String role;
  final Department department;
  final EmploymentStatus status;
  final DateTime joinedDate;
  final double salary;
  final String? avatarUrl;
  final String location;
  final String managerId;

  const Employee({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.role,
    required this.department,
    required this.status,
    required this.joinedDate,
    required this.salary,
    this.avatarUrl,
    required this.location,
    required this.managerId,
  });

  String get fullName => '$firstName $lastName';

  String get initials =>
      '${firstName[0].toUpperCase()}${lastName[0].toUpperCase()}';

  Employee copyWith({
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    String? role,
    Department? department,
    EmploymentStatus? status,
    double? salary,
    String? location,
  }) {
    return Employee(
      id: id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      department: department ?? this.department,
      status: status ?? this.status,
      joinedDate: joinedDate,
      salary: salary ?? this.salary,
      avatarUrl: avatarUrl,
      location: location ?? this.location,
      managerId: managerId,
    );
  }
}
