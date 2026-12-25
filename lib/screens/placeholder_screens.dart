import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_shell.dart';

class _PlaceholderScreen extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const _PlaceholderScreen({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 4),
          Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 40),
          FrostedCard(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 60),
                child: Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: AppColors.iceBlueBg,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.divider, width: 2),
                      ),
                      child: Icon(icon, size: 36, color: AppColors.slateBlueLight),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      '$title Module',
                      style: const TextStyle(
                        fontFamily: 'Lexend',
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppColors.slateBlue,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'This module is under development.\nFull functionality coming soon.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Lexend',
                        fontSize: 14,
                        color: AppColors.slateBlueMid,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 24),
                    FilledButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.notifications_outlined, size: 16),
                      label: const Text('Notify Me'),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.slateBlue,
                        foregroundColor: Colors.white,
                        textStyle: const TextStyle(
                          fontFamily: 'Lexend',
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});
  @override
  Widget build(BuildContext context) => const _PlaceholderScreen(
        title: 'Attendance',
        subtitle: 'Track daily attendance, check-ins and absences.',
        icon: Icons.event_note_rounded,
      );
}

class LeaveScreen extends StatelessWidget {
  const LeaveScreen({super.key});
  @override
  Widget build(BuildContext context) => const _PlaceholderScreen(
        title: 'Leave Management',
        subtitle: 'Handle leave requests, approvals, and balances.',
        icon: Icons.beach_access_rounded,
      );
}

class PayrollScreen extends StatelessWidget {
  const PayrollScreen({super.key});
  @override
  Widget build(BuildContext context) => const _PlaceholderScreen(
        title: 'Payroll',
        subtitle: 'Process salaries, deductions, and payslips.',
        icon: Icons.payments_rounded,
      );
}

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});
  @override
  Widget build(BuildContext context) => const _PlaceholderScreen(
        title: 'Reports & Analytics',
        subtitle: 'Comprehensive workforce reporting and insights.',
        icon: Icons.bar_chart_rounded,
      );
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) => const _PlaceholderScreen(
        title: 'Settings',
        subtitle: 'Configure your EMS platform preferences.',
        icon: Icons.settings_rounded,
      );
}
