# Gym Management System

A Flutter application for managing gym operations including member registration, fee management, and attendance tracking.

## Features

- **Member Management**: Register new members with personal information and membership plans
- **Fee Management**: Track member fees, due dates, and payment status
- **Attendance Tracking**: Monitor member gym attendance
- **CRUD Operations**: Complete create, read, update, delete functionality
- **Data Persistence**: Local storage using SharedPreferences

## Screenshots

### Home Screen
Main dashboard with navigation to all features

### Member Registration
Form to register new gym members with validation

### Members List
View all registered members with attendance tracking

### Fee Management
Track and manage member payments and due dates

## Getting Started

### Prerequisites
- Flutter SDK (>=3.1.0)
- Dart SDK
- Android Studio / VS Code
- Chrome browser (for web testing)

### Installation

1. Clone the repository:
```bash
git clone https://github.com/HetSoni916/Mad-practical-Gym-.git
cd Mad-practical-Gym-
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the application:
```bash
flutter run -d chrome
```

## Project Structure

```
lib/
├── main.dart                    # Main app entry point
├── member.dart                  # Member data model
├── fee.dart                     # Fee data model
├── database_service.dart        # Data persistence service
├── members_screen.dart          # Members management UI
├── fees_screen.dart            # Fee management UI
└── member_registration_screen.dart # New member registration UI
```

## Usage

1. **Register Members**: Use the "Register New Member" option to add gym members
2. **Manage Members**: View, update attendance, and delete members
3. **Add Fees**: Create fee records for members with due dates
4. **Track Payments**: Mark fees as paid and view payment history

## Technologies Used

- **Flutter**: Cross-platform mobile development framework
- **Dart**: Programming language
- **SharedPreferences**: Local data storage
- **Material Design**: UI components

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Author

**Het Soni** - [HetSoni916](https://github.com/HetSoni916)

## Acknowledgments

- Flutter team for the amazing framework
- Material Design for UI components
- SharedPreferences plugin for data persistence