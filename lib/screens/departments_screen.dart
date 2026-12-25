import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/employee.dart';
import '../theme/app_theme.dart';
import '../widgets/app_shell.dart';

class DepartmentsScreen extends StatelessWidget {
  const DepartmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = DashboardStats.byDepartment;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Departments', style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 4),
          Text(
            'Overview of all teams and their headcounts.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          LayoutBuilder(
            builder: (ctx, constraints) {
              final cols = constraints.maxWidth > 900 ? 3 :
                           constraints.maxWidth > 600 ? 2 : 1;
              final cardW = (constraints.maxWidth - (cols - 1) * 16) / cols;
              return Wrap(
                spacing: 16,
                runSpacing: 16,
                children: Department.values.map((dept) {
                  final count = stats[dept] ?? 0;
                  final employees = mockEmployees
                      .where((e) => e.department == dept)
                      .toList();
                  return SizedBox(
                    width: cardW,
                    child: _DeptCard(
                      department: dept,
                      count: count,
                      employees: employees,
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _DeptCard extends StatelessWidget {
  final Department department;
  final int count;
  final List employees;

  const _DeptCard({
    required this.department,
    required this.count,
    required this.employees,
  });

  Color get _accent => AppColors.chartPalette[
      department.index % AppColors.chartPalette.length];

  @override
  Widget build(BuildContext context) {
    return FrostedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48, height: 48,
                decoration: BoxDecoration(
                  color: _accent.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(department.icon, color: _accent, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      department.label,
                      style: const TextStyle(
                        fontFamily: 'Lexend',
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.slateBlue,
                      ),
                    ),
                    Text(
                      '$count ${count == 1 ? 'employee' : 'employees'}',
                      style: const TextStyle(
                        fontFamily: 'Lexend',
                        fontSize: 12,
                        color: AppColors.slateBlueMid,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: _accent.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '$count',
                  style: TextStyle(
                    fontFamily: 'Lexend',
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: _accent,
                  ),
                ),
              ),
            ],
          ),
          if (employees.isNotEmpty) ...[
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 12),
            const Text(
              'Team Members',
              style: TextStyle(
                fontFamily: 'Lexend',
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.slateBlueMid,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 10),
            ...employees.take(3).map((e) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      EmployeeAvatar(initials: e.initials, radius: 14),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          e.fullName,
                          style: const TextStyle(
                            fontFamily: 'Lexend',
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.slateBlue,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      StatusBadge(
                        label: e.status.label,
                        color: e.status.color,
                        bgColor: e.status.bgColor,
                      ),
                    ],
                  ),
                )),
            if (employees.length > 3)
              Text(
                '+ ${employees.length - 3} more',
                style: TextStyle(
                  fontFamily: 'Lexend',
                  fontSize: 11,
                  color: _accent,
                  fontWeight: FontWeight.w500,
                ),
              ),
          ],
        ],
      ),
    );
  }
}
