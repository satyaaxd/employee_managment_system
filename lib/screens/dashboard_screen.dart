import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../data/mock_data.dart';
import '../models/employee.dart';
import '../theme/app_theme.dart';
import '../widgets/app_shell.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 1100;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPageHeader(context),
          const SizedBox(height: 24),
          _buildKpiRow(context),
          const SizedBox(height: 24),
          isWide
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: _buildDeptBarChart(context)),
                    const SizedBox(width: 20),
                    Expanded(flex: 2, child: _buildStatusPieChart(context)),
                  ],
                )
              : Column(
                  children: [
                    _buildDeptBarChart(context),
                    const SizedBox(height: 20),
                    _buildStatusPieChart(context),
                  ],
                ),
          const SizedBox(height: 24),
          isWide
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: _buildRecentEmployees(context)),
                    const SizedBox(width: 20),
                    Expanded(flex: 2, child: _buildQuickActions(context)),
                  ],
                )
              : Column(
                  children: [
                    _buildRecentEmployees(context),
                    const SizedBox(height: 20),
                    _buildQuickActions(context),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _buildPageHeader(BuildContext context) {
    final now = DateTime.now();
    final weekday = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'][now.weekday - 1];
    final months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    final dateStr = '$weekday, ${now.day} ${months[now.month - 1]} ${now.year}';

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good morning, Ananya 👋',
                style: Theme.of(context).textTheme.displaySmall,
              ),
              const SizedBox(height: 4),
              Text(
                dateStr,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
        FilledButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.add_rounded, size: 18),
          label: const Text('Add Employee'),
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.slateBlue,
            foregroundColor: Colors.white,
            textStyle: const TextStyle(
              fontFamily: 'Lexend',
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ],
    );
  }

  Widget _buildKpiRow(BuildContext context) {
    final stats = [
      (
        title: 'Total Employees',
        value: DashboardStats.totalEmployees.toString(),
        subtitle: 'Across all departments',
        icon: Icons.people_rounded,
        iconColor: AppColors.slateBlue,
        iconBg: AppColors.slateBlue.withOpacity(0.1),
        trend: '+4.2%',
        trendUp: true,
      ),
      (
        title: 'Active Now',
        value: DashboardStats.activeEmployees.toString(),
        subtitle: 'Currently employed',
        icon: Icons.check_circle_outline_rounded,
        iconColor: AppColors.success,
        iconBg: AppColors.success.withOpacity(0.1),
        trend: null,
        trendUp: true,
      ),
      (
        title: 'On Leave',
        value: DashboardStats.onLeave.toString(),
        subtitle: 'This week',
        icon: Icons.beach_access_rounded,
        iconColor: AppColors.warning,
        iconBg: AppColors.warning.withOpacity(0.1),
        trend: '-1',
        trendUp: false,
      ),
      (
        title: 'New This Month',
        value: DashboardStats.newThisMonth.toString(),
        subtitle: 'Joined recently',
        icon: Icons.person_add_rounded,
        iconColor: AppColors.info,
        iconBg: AppColors.info.withOpacity(0.1),
        trend: '+2',
        trendUp: true,
      ),
    ];

    return LayoutBuilder(
      builder: (ctx, constraints) {
        final cols = constraints.maxWidth > 900 ? 4 :
                     constraints.maxWidth > 600 ? 2 : 1;
        return Wrap(
          spacing: 16,
          runSpacing: 16,
          children: stats.map((s) {
            final w = (constraints.maxWidth - (cols - 1) * 16) / cols;
            return SizedBox(
              width: w,
              child: MetricCard(
                title: s.title,
                value: s.value,
                subtitle: s.subtitle,
                icon: s.icon,
                iconColor: s.iconColor,
                iconBg: s.iconBg,
                trend: s.trend,
                trendUp: s.trendUp,
              ),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _buildDeptBarChart(BuildContext context) {
    final data = DashboardStats.byDepartment;
    final depts = data.entries.toList();

    return FrostedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: 'Employees by Department',
            subtitle: 'Current headcount per team',
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 220,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                barTouchData: BarTouchData(
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipColor: (_) => AppColors.slateBlue,
                    getTooltipItem: (group, groupIndex, rod, rodIndex) =>
                        BarTooltipItem(
                      '${depts[groupIndex].key.label}\n',
                      const TextStyle(
                        fontFamily: 'Lexend',
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                      children: [
                        TextSpan(
                          text: '${rod.toY.toInt()} people',
                          style: const TextStyle(
                            fontFamily: 'Lexend',
                            color: Colors.white70,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 28,
                      interval: 1,
                      getTitlesWidget: (v, meta) => Text(
                        v.toInt().toString(),
                        style: const TextStyle(
                          fontFamily: 'Lexend',
                          fontSize: 11,
                          color: AppColors.slateBlueMid,
                        ),
                      ),
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 36,
                      getTitlesWidget: (v, meta) {
                        final idx = v.toInt();
                        if (idx < 0 || idx >= depts.length) return const SizedBox();
                        return Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            _deptAbbr(depts[idx].key),
                            style: const TextStyle(
                              fontFamily: 'Lexend',
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                              color: AppColors.slateBlueMid,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                gridData: FlGridData(
                  drawHorizontalLine: true,
                  horizontalInterval: 1,
                  getDrawingHorizontalLine: (_) => FlLine(
                    color: AppColors.divider,
                    strokeWidth: 1,
                    dashArray: [4, 4],
                  ),
                  drawVerticalLine: false,
                ),
                borderData: FlBorderData(show: false),
                barGroups: List.generate(depts.length, (i) {
                  return BarChartGroupData(
                    x: i,
                    barRods: [
                      BarChartRodData(
                        toY: depts[i].value.toDouble(),
                        color: AppColors.chartPalette[i % AppColors.chartPalette.length],
                        width: 28,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(6),
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _deptAbbr(Department d) => switch (d) {
        Department.engineering => 'Eng',
        Department.design      => 'Des',
        Department.marketing   => 'Mkt',
        Department.hr          => 'HR',
        Department.finance     => 'Fin',
        Department.operations  => 'Ops',
        Department.sales       => 'Sls',
      };

  Widget _buildStatusPieChart(BuildContext context) {
    final data = DashboardStats.byStatus;
    final total = data.values.fold(0, (a, b) => a + b);

    return FrostedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            title: 'Employment Status',
            subtitle: 'Distribution overview',
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 180,
            child: PieChart(
              PieChartData(
                sectionsSpace: 3,
                centerSpaceRadius: 50,
                sections: data.entries.map((e) {
                  final pct = (e.value / total * 100).toStringAsFixed(0);
                  return PieChartSectionData(
                    value: e.value.toDouble(),
                    color: e.key.color,
                    title: '$pct%',
                    radius: 50,
                    titleStyle: const TextStyle(
                      fontFamily: 'Lexend',
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 20),
          ...data.entries.map((e) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Container(
                      width: 10, height: 10,
                      decoration: BoxDecoration(
                        color: e.key.color,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        e.key.label,
                        style: const TextStyle(
                          fontFamily: 'Lexend',
                          fontSize: 12,
                          color: AppColors.slateBlueMid,
                        ),
                      ),
                    ),
                    Text(
                      e.value.toString(),
                      style: const TextStyle(
                        fontFamily: 'Lexend',
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.slateBlue,
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildRecentEmployees(BuildContext context) {
    final recent = mockEmployees.take(5).toList();
    return FrostedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: 'Recent Employees',
            subtitle: 'Latest additions to the team',
            trailing: TextButton(
              onPressed: () {},
              child: const Text('View All →'),
            ),
          ),
          const SizedBox(height: 16),
          const Divider(),
          ...recent.map((emp) => _EmployeeListTile(employee: emp)),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    final actions = [
      (icon: Icons.person_add_rounded, label: 'Add Employee', color: AppColors.slateBlue),
      (icon: Icons.calendar_month_rounded, label: 'Schedule Leave', color: AppColors.info),
      (icon: Icons.payments_rounded, label: 'Run Payroll', color: AppColors.success),
      (icon: Icons.bar_chart_rounded, label: 'Generate Report', color: AppColors.warning),
    ];

    return FrostedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Quick Actions'),
          const SizedBox(height: 16),
          ...actions.map((a) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _ActionTile(
                  icon: a.icon,
                  label: a.label,
                  color: a.color,
                ),
              )),
        ],
      ),
    );
  }
}

class _EmployeeListTile extends StatelessWidget {
  final employee;
  const _EmployeeListTile({required this.employee});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          EmployeeAvatar(initials: employee.initials, radius: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  employee.fullName,
                  style: const TextStyle(
                    fontFamily: 'Lexend',
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.slateBlue,
                  ),
                ),
                Text(
                  employee.role,
                  style: const TextStyle(
                    fontFamily: 'Lexend',
                    fontSize: 11,
                    color: AppColors.slateBlueMid,
                  ),
                ),
              ],
            ),
          ),
          StatusBadge(
            label: employee.status.label,
            color: employee.status.color,
            bgColor: employee.status.bgColor,
          ),
        ],
      ),
    );
  }
}

class _ActionTile extends StatefulWidget {
  final IconData icon;
  final String label;
  final Color color;
  const _ActionTile({required this.icon, required this.label, required this.color});

  @override
  State<_ActionTile> createState() => _ActionTileState();
}

class _ActionTileState extends State<_ActionTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: _hovered ? widget.color.withOpacity(0.08) : AppColors.iceBlueBg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _hovered ? widget.color.withOpacity(0.3) : AppColors.divider,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 36, height: 36,
              decoration: BoxDecoration(
                color: widget.color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(widget.icon, color: widget.color, size: 18),
            ),
            const SizedBox(width: 12),
            Text(
              widget.label,
              style: const TextStyle(
                fontFamily: 'Lexend',
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColors.slateBlue,
              ),
            ),
            const Spacer(),
            Icon(Icons.arrow_forward_ios_rounded,
                size: 12, color: AppColors.slateBlueMid),
          ],
        ),
      ),
    );
  }
}
