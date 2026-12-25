import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/employee.dart';
import '../theme/app_theme.dart';
import '../widgets/app_shell.dart';
import 'employee_detail_screen.dart';

class EmployeeListScreen extends StatefulWidget {
  const EmployeeListScreen({super.key});

  @override
  State<EmployeeListScreen> createState() => _EmployeeListScreenState();
}

class _EmployeeListScreenState extends State<EmployeeListScreen> {
  String _search = '';
  Department? _filterDept;
  EmploymentStatus? _filterStatus;
  bool _showTable = true;

  List<Employee> get _filtered {
    return mockEmployees.where((e) {
      final q = _search.toLowerCase();
      final matchSearch = q.isEmpty ||
          e.fullName.toLowerCase().contains(q) ||
          e.email.toLowerCase().contains(q) ||
          e.role.toLowerCase().contains(q) ||
          e.id.toLowerCase().contains(q);
      final matchDept = _filterDept == null || e.department == _filterDept;
      final matchStatus = _filterStatus == null || e.status == _filterStatus;
      return matchSearch && matchDept && matchStatus;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          const SizedBox(height: 20),
          _buildFilters(context),
          const SizedBox(height: 20),
          _buildResultsInfo(filtered.length),
          const SizedBox(height: 12),
          _showTable
              ? _buildTable(context, filtered)
              : _buildGrid(context, filtered),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Employees',
                  style: Theme.of(context).textTheme.displaySmall),
              const SizedBox(height: 4),
              Text('Manage your entire workforce from one place.',
                  style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
        Row(
          children: [
            // View toggle
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.divider),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _ViewToggleBtn(
                    icon: Icons.table_rows_rounded,
                    selected: _showTable,
                    onTap: () => setState(() => _showTable = true),
                  ),
                  _ViewToggleBtn(
                    icon: Icons.grid_view_rounded,
                    selected: !_showTable,
                    onTap: () => setState(() => _showTable = false),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            FilledButton.icon(
              onPressed: () => _showAddDialog(context),
              icon: const Icon(Icons.add_rounded, size: 18),
              label: const Text('Add Employee'),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.slateBlue,
                foregroundColor: Colors.white,
                textStyle: const TextStyle(
                  fontFamily: 'Lexend', fontSize: 13, fontWeight: FontWeight.w600,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFilters(BuildContext context) {
    return FrostedCard(
      padding: const EdgeInsets.all(16),
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          // Search
          SizedBox(
            width: 280,
            child: TextField(
              onChanged: (v) => setState(() => _search = v),
              style: const TextStyle(
                fontFamily: 'Lexend', fontSize: 13, color: AppColors.slateBlue,
              ),
              decoration: InputDecoration(
                hintText: 'Search by name, role, email…',
                prefixIcon: const Icon(Icons.search_rounded,
                    color: AppColors.slateBlueMid, size: 18),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: AppColors.divider),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: AppColors.divider),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide:
                      const BorderSide(color: AppColors.slateBlue, width: 2),
                ),
                filled: true,
                fillColor: AppColors.iceBlueBg,
              ),
            ),
          ),
          // Department dropdown
          _buildDropdown<Department>(
            hint: 'All Departments',
            value: _filterDept,
            items: Department.values
                .map((d) => DropdownMenuItem(value: d, child: Text(d.label)))
                .toList(),
            onChanged: (v) => setState(() => _filterDept = v),
          ),
          // Status dropdown
          _buildDropdown<EmploymentStatus>(
            hint: 'All Statuses',
            value: _filterStatus,
            items: EmploymentStatus.values
                .map((s) => DropdownMenuItem(value: s, child: Text(s.label)))
                .toList(),
            onChanged: (v) => setState(() => _filterStatus = v),
          ),
          if (_filterDept != null || _filterStatus != null || _search.isNotEmpty)
            TextButton.icon(
              onPressed: () => setState(() {
                _search = '';
                _filterDept = null;
                _filterStatus = null;
              }),
              icon: const Icon(Icons.close_rounded, size: 16),
              label: const Text('Clear'),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.error,
                textStyle: const TextStyle(
                  fontFamily: 'Lexend', fontSize: 12, fontWeight: FontWeight.w500,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildDropdown<T>({
    required String hint,
    required T? value,
    required List<DropdownMenuItem<T>> items,
    required ValueChanged<T?> onChanged,
  }) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.iceBlueBg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: value != null ? AppColors.slateBlue : AppColors.divider,
          width: value != null ? 1.5 : 1,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          hint: Text(
            hint,
            style: const TextStyle(
              fontFamily: 'Lexend',
              fontSize: 13,
              color: AppColors.slateBlueMid,
            ),
          ),
          value: value,
          items: items,
          onChanged: onChanged,
          style: const TextStyle(
            fontFamily: 'Lexend',
            fontSize: 13,
            color: AppColors.slateBlue,
          ),
          icon: const Icon(Icons.expand_more_rounded,
              color: AppColors.slateBlueMid, size: 18),
          isDense: true,
          dropdownColor: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget _buildResultsInfo(int count) {
    return Row(
      children: [
        Text(
          '$count employee${count == 1 ? '' : 's'} found',
          style: const TextStyle(
            fontFamily: 'Lexend',
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: AppColors.slateBlueMid,
          ),
        ),
      ],
    );
  }

  Widget _buildTable(BuildContext context, List<Employee> employees) {
    if (employees.isEmpty) return _buildEmptyState();

    return FrostedCard(
      padding: EdgeInsets.zero,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            columns: const [
              DataColumn(label: Text('Employee')),
              DataColumn(label: Text('ID')),
              DataColumn(label: Text('Department')),
              DataColumn(label: Text('Role')),
              DataColumn(label: Text('Status')),
              DataColumn(label: Text('Location')),
              DataColumn(label: Text('Actions')),
            ],
            rows: employees.map((emp) {
              return DataRow(
                cells: [
                  DataCell(
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        EmployeeAvatar(initials: emp.initials, radius: 16),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              emp.fullName,
                              style: const TextStyle(
                                fontFamily: 'Lexend',
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                                color: AppColors.slateBlue,
                              ),
                            ),
                            Text(
                              emp.email,
                              style: const TextStyle(
                                fontFamily: 'Lexend',
                                fontSize: 11,
                                color: AppColors.slateBlueMid,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  DataCell(Text(emp.id,
                      style: const TextStyle(
                        fontFamily: 'Lexend',
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.slateBlueLight,
                      ))),
                  DataCell(Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(emp.department.icon,
                          size: 14, color: AppColors.slateBlueLight),
                      const SizedBox(width: 6),
                      Text(emp.department.label),
                    ],
                  )),
                  DataCell(Text(emp.role)),
                  DataCell(StatusBadge(
                    label: emp.status.label,
                    color: emp.status.color,
                    bgColor: emp.status.bgColor,
                  )),
                  DataCell(Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.location_on_outlined,
                          size: 13, color: AppColors.slateBlueMid),
                      const SizedBox(width: 4),
                      Text(emp.location),
                    ],
                  )),
                  DataCell(Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _TableActionBtn(
                        icon: Icons.visibility_outlined,
                        tooltip: 'View',
                        onTap: () => _openDetail(context, emp),
                      ),
                      const SizedBox(width: 4),
                      _TableActionBtn(
                        icon: Icons.edit_outlined,
                        tooltip: 'Edit',
                        onTap: () {},
                      ),
                      const SizedBox(width: 4),
                      _TableActionBtn(
                        icon: Icons.delete_outline_rounded,
                        tooltip: 'Delete',
                        color: AppColors.error,
                        onTap: () {},
                      ),
                    ],
                  )),
                ],
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildGrid(BuildContext context, List<Employee> employees) {
    if (employees.isEmpty) return _buildEmptyState();
    return LayoutBuilder(builder: (ctx, constraints) {
      final cols = constraints.maxWidth > 900
          ? 3
          : constraints.maxWidth > 600
              ? 2
              : 1;
      final cardW = (constraints.maxWidth - (cols - 1) * 16) / cols;
      return Wrap(
        spacing: 16,
        runSpacing: 16,
        children: employees
            .map((e) => SizedBox(width: cardW, child: _EmployeeCard(employee: e,
              onView: () => _openDetail(context, e))))
            .toList(),
      );
    });
  }

  Widget _buildEmptyState() {
    return FrostedCard(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: Column(
            children: [
              Icon(Icons.people_outline_rounded,
                  size: 64, color: AppColors.divider),
              const SizedBox(height: 16),
              const Text(
                'No employees found',
                style: TextStyle(
                  fontFamily: 'Lexend',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.slateBlueMid,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Try adjusting your search or filters.',
                style: TextStyle(
                  fontFamily: 'Lexend',
                  fontSize: 13,
                  color: AppColors.slateBlueMid,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openDetail(BuildContext context, Employee emp) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => EmployeeDetailScreen(employee: emp)),
    );
  }

  void _showAddDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => const _AddEmployeeDialog(),
    );
  }
}

class _ViewToggleBtn extends StatelessWidget {
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  const _ViewToggleBtn({required this.icon, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.slateBlue : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Icon(icon,
            size: 18, color: selected ? Colors.white : AppColors.slateBlueMid),
      ),
    );
  }
}

class _TableActionBtn extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final Color color;
  final VoidCallback onTap;
  const _TableActionBtn({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.color = AppColors.slateBlueLight,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: color.withOpacity(0.08),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 14, color: color),
        ),
      ),
    );
  }
}

class _EmployeeCard extends StatelessWidget {
  final Employee employee;
  final VoidCallback onView;
  const _EmployeeCard({required this.employee, required this.onView});

  @override
  Widget build(BuildContext context) {
    return FrostedCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              EmployeeAvatar(initials: employee.initials, radius: 24),
              const Spacer(),
              StatusBadge(
                label: employee.status.label,
                color: employee.status.color,
                bgColor: employee.status.bgColor,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            employee.fullName,
            style: const TextStyle(
              fontFamily: 'Lexend',
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppColors.slateBlue,
            ),
          ),
          const SizedBox(height: 2),
          Text(employee.role,
              style: const TextStyle(
                fontFamily: 'Lexend',
                fontSize: 12,
                color: AppColors.slateBlueMid,
              )),
          const SizedBox(height: 12),
          _infoRow(Icons.apartment_outlined, employee.department.label),
          const SizedBox(height: 4),
          _infoRow(Icons.location_on_outlined, employee.location),
          const SizedBox(height: 4),
          _infoRow(Icons.email_outlined, employee.email),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: onView,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.slateBlue,
                    side: const BorderSide(color: AppColors.divider),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    textStyle: const TextStyle(
                      fontFamily: 'Lexend',
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  child: const Text('View Profile'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 13, color: AppColors.slateBlueMid),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontFamily: 'Lexend',
              fontSize: 11,
              color: AppColors.slateBlueMid,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
//  Add Employee Dialog
// ─────────────────────────────────────────────
class _AddEmployeeDialog extends StatefulWidget {
  const _AddEmployeeDialog();

  @override
  State<_AddEmployeeDialog> createState() => _AddEmployeeDialogState();
}

class _AddEmployeeDialogState extends State<_AddEmployeeDialog> {
  final _formKey = GlobalKey<FormState>();
  Department _dept = Department.engineering;
  EmploymentStatus _status = EmploymentStatus.active;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        width: 560,
        padding: const EdgeInsets.all(28),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    'Add New Employee',
                    style: TextStyle(
                      fontFamily: 'Lexend',
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.slateBlue,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close_rounded),
                    style: IconButton.styleFrom(
                      foregroundColor: AppColors.slateBlueMid,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(child: _field('First Name', 'John')),
                  const SizedBox(width: 12),
                  Expanded(child: _field('Last Name', 'Doe')),
                ],
              ),
              const SizedBox(height: 12),
              _field('Email', 'john.doe@nexacorp.io'),
              const SizedBox(height: 12),
              _field('Role / Job Title', 'Software Engineer'),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _dropdownField<Department>(
                      label: 'Department',
                      value: _dept,
                      items: Department.values
                          .map((d) => DropdownMenuItem(
                              value: d, child: Text(d.label)))
                          .toList(),
                      onChanged: (v) => setState(() => _dept = v!),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _dropdownField<EmploymentStatus>(
                      label: 'Status',
                      value: _status,
                      items: EmploymentStatus.values
                          .map((s) => DropdownMenuItem(
                              value: s, child: Text(s.label)))
                          .toList(),
                      onChanged: (v) => setState(() => _status = v!),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                  const SizedBox(width: 12),
                  FilledButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Employee added successfully!'),
                          ),
                        );
                      }
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.slateBlue,
                    ),
                    child: const Text('Add Employee'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(String label, String hint) {
    return TextFormField(
      validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
      style: const TextStyle(
        fontFamily: 'Lexend', fontSize: 13, color: AppColors.slateBlue,
      ),
      decoration: InputDecoration(labelText: label, hintText: hint),
    );
  }

  Widget _dropdownField<T>({
    required String label,
    required T value,
    required List<DropdownMenuItem<T>> items,
    required ValueChanged<T?> onChanged,
  }) {
    return DropdownButtonFormField<T>(
      value: value,
      items: items,
      onChanged: onChanged,
      style: const TextStyle(
        fontFamily: 'Lexend', fontSize: 13, color: AppColors.slateBlue,
      ),
      decoration: InputDecoration(labelText: label),
      dropdownColor: Colors.white,
      borderRadius: BorderRadius.circular(12),
    );
  }
}
