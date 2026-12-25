import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/sidebar.dart';
import '../widgets/app_shell.dart';
import '../screens/dashboard_screen.dart';
import '../screens/employee_list_screen.dart';
import '../screens/departments_screen.dart';
import '../screens/placeholder_screens.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;

  // Screen registry aligned with AppSidebar.navItems
  static const List<Widget> _screens = [
    DashboardScreen(),
    EmployeeListScreen(),
    DepartmentsScreen(),
    AttendanceScreen(),
    LeaveScreen(),
    PayrollScreen(),
    ReportsScreen(),
    SettingsScreen(),
  ];

  static const List<String> _titles = [
    'Dashboard',
    'Employees',
    'Departments',
    'Attendance',
    'Leave Management',
    'Payroll',
    'Reports',
    'Settings',
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isWide = size.width > 768;

    return Scaffold(
      backgroundColor: AppColors.iceBlueBg,
      // Mobile drawer
      drawer: isWide
          ? null
          : Drawer(
              child: AppSidebar(
                selectedIndex: _selectedIndex,
                onItemSelected: (i) {
                  setState(() => _selectedIndex = i);
                  Navigator.pop(context);
                },
              ),
            ),
      body: Row(
        children: [
          // Sidebar (desktop)
          if (isWide)
            AppSidebar(
              selectedIndex: _selectedIndex,
              onItemSelected: (i) => setState(() => _selectedIndex = i),
            ),
          // Main content
          Expanded(
            child: Column(
              children: [
                _buildTopBar(context, isWide),
                Expanded(
                  child: MarbleBackground(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      transitionBuilder: (child, animation) => FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0.02, 0),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        ),
                      ),
                      child: KeyedSubtree(
                        key: ValueKey(_selectedIndex),
                        child: _screens[_selectedIndex],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar(BuildContext context, bool isWide) {
    return Container(
      height: 64,
      decoration: const BoxDecoration(
        color: AppColors.slateBlue,
        boxShadow: [
          BoxShadow(
            color: Color(0x1A2C3E50),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          if (!isWide)
            IconButton(
              icon: const Icon(Icons.menu_rounded, color: Colors.white),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
          if (!isWide) const SizedBox(width: 8),
          // Breadcrumb
          Row(
            children: [
              const Icon(Icons.home_rounded, color: Colors.white54, size: 16),
              const SizedBox(width: 6),
              const Text(
                'NexaCorp EMS',
                style: TextStyle(
                  fontFamily: 'Lexend',
                  fontSize: 13,
                  color: Colors.white54,
                ),
              ),
              const SizedBox(width: 6),
              const Icon(Icons.chevron_right_rounded,
                  color: Colors.white38, size: 16),
              const SizedBox(width: 6),
              Text(
                _titles[_selectedIndex],
                style: const TextStyle(
                  fontFamily: 'Lexend',
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const Spacer(),
          // Search
          Container(
            width: 200,
            height: 36,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white24),
            ),
            child: const Row(
              children: [
                SizedBox(width: 12),
                Icon(Icons.search_rounded, color: Colors.white54, size: 16),
                SizedBox(width: 8),
                Text(
                  'Quick search…',
                  style: TextStyle(
                    fontFamily: 'Lexend',
                    fontSize: 12,
                    color: Colors.white54,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // Notifications
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined,
                    color: Colors.white, size: 20),
                onPressed: () {},
              ),
              Positioned(
                top: 6, right: 6,
                child: Container(
                  width: 8, height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.error,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
          // Avatar
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              color: AppColors.slateBlueLight,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.white30, width: 1.5),
            ),
            child: const Center(
              child: Text(
                'AS',
                style: TextStyle(
                  fontFamily: 'Lexend',
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
