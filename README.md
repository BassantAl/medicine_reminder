
# Medicine Reminder

A Flutter application designed to help users manage their medications, organize dose schedules, and track their medication history.

Medicine Reminder makes it easier to stay on schedule by allowing users to add medicines, customize dose times, receive reminders, and monitor their adherence.

## Screenshots

<table>
  <tr>
    <td align="center">
      <img src="assets/images/image1.png" width="200" alt="Home Screen"/>
    </td>
    <td align="center">
      <img src="assets/images/image2.png" width="200" alt="Add Medicine Screen"/>
    </td>
    <td align="center">
      <img src="assets/images/image3.png" width="200" alt="Medicine Details Screen"/>
    </td>
  </tr>
  <tr>
    <td align="center">
      <img src="assets/images/image4.png" width="200" alt="Dose History Screen"/>
    </td>
    <td align="center">
      <img src="assets/images/image5.png" width="200" alt="Analytics Screen"/>
    </td>
    <td align="center">
      <img src="assets/images/image6.png" width="200" alt="Settings Screen"/>
    </td>
  </tr>
</table>

## Features

- **Medicine Management:** Add, edit, view, and delete medicines.
- **Flexible Dose Scheduling:** Set daily, custom weekly, or specific dose schedules.
- **Individual Dose Settings:** Configure different dose amounts for each selected day.
- **Medication Reminders:** Enable or disable notifications for scheduled doses.
- **Dose Tracking:** Track medication status, including taken, skipped, and missed doses.
- **Dose History:** View previous medication records.
- **Analytics:** Monitor medication adherence and review performance over time.
- **Multilingual Support:** Switch between Arabic and English.
- **Theme Customization:** Support for light mode, dark mode, and system theme.
- **Local Storage:** Store medicine information and dose records locally using SQLite.

## Technologies & Packages

- Flutter & Dart
- BLoC / Cubit for state management
- MVVM Architecture
- Clean Architecture principles
- SQLite (sqflite) for local database
- SharedPreferences for local settings
- GoRouter for navigation
- GetIt for dependency injection
- Dartz for functional error handling
- Flutter Localizations for multilingual support

## Architecture

The project follows a layered architecture to separate responsibilities and keep the code organized.

- **Presentation Layer:** Screens, widgets, Cubits, and UI state management.
- **Domain Layer:** Business logic and use cases.
- **Data Layer:** Models, repositories, and local data sources.

## Database

The application uses SQLite to manage medication data through the following tables:

- **Medicine:** Stores medicine information.
- **DoseSchedule:** Stores frequency, selected days, dose times, and date ranges.
- **DailyDose:** Stores dose amounts for individual days.
- **DoseHistory:** Stores scheduled dose records and their statuses.

## Localization

The application supports two languages:

- English
- Arabic

The interface supports right-to-left (RTL) layout for Arabic.

## Getting Started

1. Clone the repository:

   ```bash
   git clone https://github.com/BassantAl/medicine_reminder.git
   ```

2. Navigate to the project directory:

   ```bash
   cd medicine_reminder
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Run the application:

   ```bash
   flutter run
   ```

## Requirements

- Flutter SDK
- Dart SDK
- Android Studio or VS Code
- Android or iOS device/emulator

## Developer

**Bassant Ali Mohammed**

- GitHub: [BassantAl](https://github.com/BassantAl)

