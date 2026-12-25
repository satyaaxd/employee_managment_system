# NexaCorp EMS — Flutter Web Employee Management System

A professional **Employee Management System** built with **Flutter Web** and **Material 3**, featuring a high-contrast ice-blue palette, marble-textured scaffold backgrounds, and the Lexend typeface.

---

## ✨ Features

| Module | Status | Description |
|---|---|---|
| 🏠 Dashboard | ✅ Complete | KPI cards, department bar chart, status pie chart, recent employees |
| 👥 Employees | ✅ Complete | Search, filter by dept/status, table & grid views, add employee dialog |
| 🏢 Departments | ✅ Complete | Department cards with member lists and headcounts |
| 📅 Attendance | 🔜 Stub | Placeholder with coming soon UI |
| 🌴 Leave | 🔜 Stub | Placeholder with coming soon UI |
| 💳 Payroll | 🔜 Stub | Placeholder with coming soon UI |
| 📊 Reports | 🔜 Stub | Placeholder with coming soon UI |
| ⚙️ Settings | 🔜 Stub | Placeholder with coming soon UI |
| 👤 Employee Profile | ✅ Complete | Full detail screen with leave summary |

---

## 🎨 Design System

### Color Palette
| Token | Hex | Usage |
|---|---|---|
| `iceBlueBg` | `#E3F2FD` | Scaffold background, card fills |
| `slateBlue` | `#2C3E50` | Primary headers, sidebar base, app bar |
| `slateBlueMid` | `#34495E` | Body text, secondary labels |
| `slateBlueLight` | `#4A6FA5` | Accents, links, chart primary |
| `sidebarBg` | `#1E2D3D` | Left navigation sidebar |
| `success` | `#27AE60` | Active status, positive trends |
| `warning` | `#F39C12` | On-leave status, caution |
| `error` | `#E74C3C` | Resigned, delete actions |
| `info` | `#2980B9` | Probation, info states |

### Typography
- **Primary font**: Lexend (loaded via Google Fonts + optional local asset)
- Weight scale: 400 (body), 500 (label), 600 (subheadings), 700 (display)
- Letter-spacing: -0.5px on display, 0.5–1.2px on uppercase labels

### Components
- `FrostedCard` — glass-effect card with border and soft shadow
- `MetricCard` — KPI tile with icon, value, trend badge
- `EmployeeAvatar` — initials-based avatar with deterministic color
- `StatusBadge` — pill badge with color-coded dot indicator
- `AppSidebar` — 240 px collapsible sidebar with active state animations
- `MarbleBackground` — procedural CustomPainter marble veins (no asset needed)
- `MarbleBackgroundPainter` — pure Canvas paint; drop `assets/images/marble.jpg` to switch to image overlay

---

## 📁 Project Structure

```
lib/
├── main.dart                    # App entry point
├── theme/
│   └── app_theme.dart           # Material 3 ThemeData + AppColors
├── models/
│   └── employee.dart            # Employee, Department, EmploymentStatus
├── data/
│   └── mock_data.dart           # 12 mock employees + DashboardStats
├── widgets/
│   ├── app_shell.dart           # MarbleBackground, FrostedCard, MetricCard, etc.
│   └── sidebar.dart             # AppSidebar + NavItem + _NavTile
└── screens/
    ├── main_layout.dart         # Responsive layout shell (sidebar + top bar)
    ├── dashboard_screen.dart    # KPI, bar chart, pie chart, recent list
    ├── employee_list_screen.dart# Table/grid view, search, filter, add dialog
    ├── employee_detail_screen.dart # Full profile with leave summary
    ├── departments_screen.dart  # Department cards
    └── placeholder_screens.dart # Attendance, Leave, Payroll, Reports, Settings
web/
├── index.html                   # Custom loading screen + Lexend font preload
└── manifest.json                # PWA manifest
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK ≥ 3.19.0
- Dart SDK ≥ 3.3.0
- Chrome / Edge for web development

### Install Dependencies
```bash
cd employee_management_system
flutter pub get
```

### Run on Web
```bash
flutter run -d chrome
# or for a specific port:
flutter run -d chrome --web-port 8080
```

### Build for Production
```bash
flutter build web --release --web-renderer canvaskit
# Output: build/web/
```

---

## 🖼️ Adding a Marble Texture Image

1. Place a marble JPG at `assets/images/marble.jpg`
2. The `pubspec.yaml` already declares `assets/images/`
3. In `main_layout.dart`, change `MarbleBackground(useImageAsset: false, ...)` to `useImageAsset: true`

The `MarbleBackground` widget blends the image with `AppColors.iceBlueBg` using `BlendMode.hardLight` at 70% opacity for a subtle professional look.

---

## 🔤 Adding Local Lexend Fonts

Download from [Google Fonts — Lexend](https://fonts.google.com/specimen/Lexend) and place:

```
assets/fonts/
├── Lexend-Regular.ttf
├── Lexend-Medium.ttf
├── Lexend-SemiBold.ttf
└── Lexend-Bold.ttf
```

The `pubspec.yaml` already declares these. Remove the `google_fonts` import from `app_theme.dart` and use `fontFamily: 'Lexend'` directly once local fonts are present.

---

## 📦 Key Dependencies

| Package | Version | Purpose |
|---|---|---|
| `google_fonts` | ^6.2.1 | Lexend font (network fallback) |
| `fl_chart` | ^0.69.0 | Bar chart, pie chart |
| `intl` | ^0.19.0 | Date & currency formatting |
| `provider` | ^6.1.2 | State management (ready to expand) |
| `go_router` | ^14.2.7 | URL-based routing (ready to expand) |

---

## 🗺️ Extending the Project

### Adding Real State Management
The project is wired with `provider` in `pubspec.yaml`. Create a `ChangeNotifier`:

```dart
// lib/providers/employee_provider.dart
class EmployeeProvider extends ChangeNotifier {
  List<Employee> _employees = mockEmployees;
  List<Employee> get employees => _employees;

  void add(Employee e) {
    _employees = [..._employees, e];
    notifyListeners();
  }
}
```

Then wrap `MaterialApp` in `MultiProvider`.

### Adding Real Routing
`go_router` is included. Replace `MainLayout`'s `AnimatedSwitcher` with proper routes:

```dart
final router = GoRouter(routes: [
  GoRoute(path: '/', builder: (_, __) => const DashboardScreen()),
  GoRoute(path: '/employees', builder: (_, __) => const EmployeeListScreen()),
  // ...
]);
```

---

*Built with Flutter Web 3.x + Material 3 · Lexend typeface · NexaCorp EMS*

## Snapshot status

The dashboard, employee directory and departments use sample data. Several navigation items still open placeholder screens. This checkout also lacks the fonts and image directory declared in `pubspec.yaml`. Restore those assets before building the Flutter app.
