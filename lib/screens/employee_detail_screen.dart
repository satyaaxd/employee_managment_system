import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/employee.dart';
import '../theme/app_theme.dart';
import '../widgets/app_shell.dart';

class EmployeeDetailScreen extends StatelessWidget {
  final Employee employee;

  const EmployeeDetailScreen({super.key, required this.employee});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 900;
    return Scaffold(
      backgroundColor: AppColors.iceBlueBg,
      appBar: AppBar(
        title: Text('${employee.fullName} — Profile'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.edit_rounded, size: 16),
            label: const Text('Edit'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(color: Colors.white54),
              textStyle: const TextStyle(
                fontFamily: 'Lexend', fontSize: 13, fontWeight: FontWeight.w500,
              ),
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: MarbleBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: isWide
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(width: 280, child: _buildProfileCard(context)),
                    const SizedBox(width: 20),
                    Expanded(child: _buildDetailsPanel(context)),
                  ],
                )
              : Column(
                  children: [
                    _buildProfileCard(context),
                    const SizedBox(height: 20),
                    _buildDetailsPanel(context),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildProfileCard(BuildContext context) {
    return FrostedCard(
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                height: 80,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.slateBlue,
                      AppColors.slateBlueLight,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12),
                  ),
                ),
              ),
              Positioned(
                bottom: -32,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 4),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.slateBlue.withOpacity(0.2),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: EmployeeAvatar(initials: employee.initials, radius: 36),
                ),
              ),
            ],
          ),
          const SizedBox(height: 44),
          Text(
            employee.fullName,
            style: const TextStyle(
              fontFamily: 'Lexend',
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.slateBlue,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            employee.role,
            style: const TextStyle(
              fontFamily: 'Lexend',
              fontSize: 13,
              color: AppColors.slateBlueMid,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          StatusBadge(
            label: employee.status.label,
            color: employee.status.color,
            bgColor: employee.status.bgColor,
          ),
          const SizedBox(height: 20),
          const Divider(),
          const SizedBox(height: 16),
          _profileInfo(Icons.badge_outlined, 'ID', employee.id),
          _profileInfo(Icons.apartment_rounded, 'Department',
              employee.department.label),
          _profileInfo(Icons.location_on_outlined, 'Location', employee.location),
          _profileInfo(Icons.calendar_today_outlined, 'Joined',
              DateFormat('dd MMM yyyy').format(employee.joinedDate)),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _socialBtn(Icons.email_outlined, 'Email', AppColors.info),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _socialBtn(Icons.phone_outlined, 'Call', AppColors.success),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _profileInfo(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 14, color: AppColors.slateBlueMid),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontFamily: 'Lexend',
                  fontSize: 10,
                  color: AppColors.slateBlueMid,
                  letterSpacing: 0.5,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontFamily: 'Lexend',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.slateBlue,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _socialBtn(IconData icon, String label, Color color) {
    return OutlinedButton.icon(
      onPressed: () {},
      icon: Icon(icon, size: 14, color: color),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: color,
        side: BorderSide(color: color.withOpacity(0.3)),
        textStyle: const TextStyle(
          fontFamily: 'Lexend', fontSize: 12, fontWeight: FontWeight.w500,
        ),
        padding: const EdgeInsets.symmetric(vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Widget _buildDetailsPanel(BuildContext context) {
    return Column(
      children: [
        // Personal Information
        FrostedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(title: 'Personal Information'),
              const SizedBox(height: 20),
              Wrap(
                spacing: 24,
                runSpacing: 16,
                children: [
                  _detailField('Full Name', employee.fullName),
                  _detailField('Email', employee.email),
                  _detailField('Phone', employee.phone),
                  _detailField('Location', employee.location),
                  _detailField('Employee ID', employee.id),
                  _detailField('Manager ID', employee.managerId),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        // Employment Details
        FrostedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(title: 'Employment Details'),
              const SizedBox(height: 20),
              Wrap(
                spacing: 24,
                runSpacing: 16,
                children: [
                  _detailField('Job Title', employee.role),
                  _detailField('Department', employee.department.label),
                  _detailField('Status', employee.status.label),
                  _detailField('Joined Date',
                      DateFormat('dd MMM yyyy').format(employee.joinedDate)),
                  _detailField(
                      'Annual Salary',
                      NumberFormat.currency(symbol: '₹', decimalDigits: 0)
                          .format(employee.salary)),
                  _detailField('Employment Type', 'Full-time'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        // Leave Summary
        FrostedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(title: 'Leave Summary — 2024'),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(child: _leaveCard('Casual', 8, 12, AppColors.info)),
                  const SizedBox(width: 12),
                  Expanded(child: _leaveCard('Sick', 3, 10, AppColors.warning)),
                  const SizedBox(width: 12),
                  Expanded(child: _leaveCard('Annual', 15, 21, AppColors.success)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _detailField(String label, String value) {
    return SizedBox(
      width: 200,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              fontFamily: 'Lexend',
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: AppColors.slateBlueMid,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'Lexend',
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.slateBlue,
            ),
          ),
        ],
      ),
    );
  }

  Widget _leaveCard(String type, int used, int total, Color color) {
    final pct = used / total;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            type,
            style: TextStyle(
              fontFamily: 'Lexend',
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '$used / $total days',
            style: const TextStyle(
              fontFamily: 'Lexend',
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.slateBlue,
            ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: pct,
              minHeight: 6,
              backgroundColor: color.withOpacity(0.15),
              valueColor: AlwaysStoppedAnimation(color),
            ),
          ),
        ],
      ),
    );
  }
}
