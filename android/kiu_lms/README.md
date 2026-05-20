# KIU LMS — Flutter App

A Flutter implementation of the KIU Learning Management System with a full Admin Panel.

## Project Structure

```
lib/
├── main.dart                        # App entry point
├── constants/
│   └── app_colors.dart              # Colors, theme constants
├── models/
│   └── app_data.dart                # Data models + static data
├── widgets/
│   ├── common_widgets.dart          # Reusable UI components
│   └── admin_sidebar.dart           # Sliding admin sidebar/drawer
└── screens/
    ├── home_screen.dart             # Main LMS home page
    └── admin/
        ├── dashboard_panel.dart     # Admin dashboard with stats
        ├── students_panel.dart      # Student management table
        ├── complaints_panel.dart    # Complaint tracking (interactive)
        ├── fees_panel.dart          # Fee management + transactions
        ├── settings_panel.dart      # System settings with toggles
        └── generic_panel.dart       # Placeholder for other sections
```

## Features

### Home Screen
- KIU navbar with Admin Panel button
- 8 student/faculty service cards (Faculty Login, Student Login, Print Admit Card, etc.)
- 8 admin summary cards with live stats

### Admin Sidebar
- Slide-in drawer from the left
- 6 sections: Overview, User Management, Academic, Finance, Services, System
- Notification badges on Complaints (5) and Challans (12)
- Active state highlighting

### Admin Panels
| Panel | Features |
|-------|----------|
| Dashboard | Stats grid + recent activity feed |
| Students | Searchable table with status badges + view actions |
| Complaints | Interactive resolve/view with live status updates |
| Fees | Stats + transaction history |
| Settings | Toggle switches + danger zone with confirmation dialogs |
| Generic | Placeholder for Courses, Exams, Results, Attendance, etc. |

## Setup & Run

```bash
# Get dependencies
flutter pub get

# Run on desktop (recommended for full layout)
flutter run -d macos
flutter run -d windows
flutter run -d linux

# Run on web
flutter run -d chrome

# Run on mobile (layout is optimized for tablet/desktop — mobile may need adjustments)
flutter run -d ios
flutter run -d android
```

## Notes

- The grid layout (4-column) is designed for tablet/desktop screens (≥800px wide).
- For mobile, consider switching to a 2-column grid — adjust `crossAxisCount` in `home_screen.dart`.
- All data is in-memory (no backend). Connect to your API by replacing the static lists in `app_data.dart`.
