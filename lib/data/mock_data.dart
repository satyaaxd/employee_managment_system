import '../models/employee.dart';

final List<Employee> mockEmployees = [
  Employee(
    id: 'EMP001',
    firstName: 'Arjun',
    lastName: 'Sharma',
    email: 'arjun.sharma@nexacorp.io',
    phone: '+91 98765 43210',
    role: 'Senior Software Engineer',
    department: Department.engineering,
    status: EmploymentStatus.active,
    joinedDate: DateTime(2021, 3, 15),
    salary: 185000,
    location: 'Bangalore, IN',
    managerId: 'EMP010',
  ),
  Employee(
    id: 'EMP002',
    firstName: 'Priya',
    lastName: 'Nair',
    email: 'priya.nair@nexacorp.io',
    phone: '+91 91234 56789',
    role: 'Lead UX Designer',
    department: Department.design,
    status: EmploymentStatus.active,
    joinedDate: DateTime(2020, 7, 1),
    salary: 160000,
    location: 'Mumbai, IN',
    managerId: 'EMP011',
  ),
  Employee(
    id: 'EMP003',
    firstName: 'Rohan',
    lastName: 'Mehta',
    email: 'rohan.mehta@nexacorp.io',
    phone: '+91 99887 76655',
    role: 'Product Manager',
    department: Department.operations,
    status: EmploymentStatus.active,
    joinedDate: DateTime(2019, 11, 20),
    salary: 210000,
    location: 'Hyderabad, IN',
    managerId: 'EMP010',
  ),
  Employee(
    id: 'EMP004',
    firstName: 'Sneha',
    lastName: 'Gupta',
    email: 'sneha.gupta@nexacorp.io',
    phone: '+91 88990 11223',
    role: 'Marketing Specialist',
    department: Department.marketing,
    status: EmploymentStatus.onLeave,
    joinedDate: DateTime(2022, 1, 10),
    salary: 120000,
    location: 'Delhi, IN',
    managerId: 'EMP012',
  ),
  Employee(
    id: 'EMP005',
    firstName: 'Vikram',
    lastName: 'Patel',
    email: 'vikram.patel@nexacorp.io',
    phone: '+91 77665 44332',
    role: 'Finance Analyst',
    department: Department.finance,
    status: EmploymentStatus.active,
    joinedDate: DateTime(2020, 5, 18),
    salary: 140000,
    location: 'Ahmedabad, IN',
    managerId: 'EMP013',
  ),
  Employee(
    id: 'EMP006',
    firstName: 'Kavya',
    lastName: 'Reddy',
    email: 'kavya.reddy@nexacorp.io',
    phone: '+91 85214 96375',
    role: 'HR Business Partner',
    department: Department.hr,
    status: EmploymentStatus.active,
    joinedDate: DateTime(2021, 8, 5),
    salary: 130000,
    location: 'Chennai, IN',
    managerId: 'EMP014',
  ),
  Employee(
    id: 'EMP007',
    firstName: 'Aditya',
    lastName: 'Kumar',
    email: 'aditya.kumar@nexacorp.io',
    phone: '+91 96325 87410',
    role: 'DevOps Engineer',
    department: Department.engineering,
    status: EmploymentStatus.probation,
    joinedDate: DateTime(2024, 2, 1),
    salary: 150000,
    location: 'Pune, IN',
    managerId: 'EMP010',
  ),
  Employee(
    id: 'EMP008',
    firstName: 'Meera',
    lastName: 'Iyer',
    email: 'meera.iyer@nexacorp.io',
    phone: '+91 74125 63987',
    role: 'Sales Executive',
    department: Department.sales,
    status: EmploymentStatus.active,
    joinedDate: DateTime(2022, 9, 12),
    salary: 110000,
    location: 'Kochi, IN',
    managerId: 'EMP015',
  ),
  Employee(
    id: 'EMP009',
    firstName: 'Suresh',
    lastName: 'Babu',
    email: 'suresh.babu@nexacorp.io',
    phone: '+91 63214 75896',
    role: 'Frontend Developer',
    department: Department.engineering,
    status: EmploymentStatus.resigned,
    joinedDate: DateTime(2020, 4, 22),
    salary: 145000,
    location: 'Bangalore, IN',
    managerId: 'EMP010',
  ),
  Employee(
    id: 'EMP010',
    firstName: 'Ananya',
    lastName: 'Singh',
    email: 'ananya.singh@nexacorp.io',
    phone: '+91 98001 23456',
    role: 'VP Engineering',
    department: Department.engineering,
    status: EmploymentStatus.active,
    joinedDate: DateTime(2018, 6, 1),
    salary: 350000,
    location: 'Bangalore, IN',
    managerId: 'EMP099',
  ),
  Employee(
    id: 'EMP011',
    firstName: 'Rahul',
    lastName: 'Verma',
    email: 'rahul.verma@nexacorp.io',
    phone: '+91 97001 23456',
    role: 'Design Director',
    department: Department.design,
    status: EmploymentStatus.active,
    joinedDate: DateTime(2019, 3, 14),
    salary: 280000,
    location: 'Mumbai, IN',
    managerId: 'EMP099',
  ),
  Employee(
    id: 'EMP012',
    firstName: 'Divya',
    lastName: 'Krishnan',
    email: 'divya.krishnan@nexacorp.io',
    phone: '+91 96001 23456',
    role: 'Head of Marketing',
    department: Department.marketing,
    status: EmploymentStatus.active,
    joinedDate: DateTime(2019, 7, 22),
    salary: 260000,
    location: 'Delhi, IN',
    managerId: 'EMP099',
  ),
];

// Dashboard Stats
class DashboardStats {
  static int get totalEmployees => mockEmployees.length;
  static int get activeEmployees =>
      mockEmployees.where((e) => e.status == EmploymentStatus.active).length;
  static int get onLeave =>
      mockEmployees.where((e) => e.status == EmploymentStatus.onLeave).length;
  static int get newThisMonth => 2;
  static double get avgSalary =>
      mockEmployees.map((e) => e.salary).reduce((a, b) => a + b) /
      mockEmployees.length;

  static Map<Department, int> get byDepartment {
    final map = <Department, int>{};
    for (final e in mockEmployees) {
      map[e.department] = (map[e.department] ?? 0) + 1;
    }
    return map;
  }

  static Map<EmploymentStatus, int> get byStatus {
    final map = <EmploymentStatus, int>{};
    for (final e in mockEmployees) {
      map[e.status] = (map[e.status] ?? 0) + 1;
    }
    return map;
  }
}
