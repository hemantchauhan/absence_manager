# Absence Manager

A Flutter application for managing employee absences. Built as part of a coding challenge to demonstrate clean architecture, state management and testable code. This app displays a paginated list of absences with filtering capabilities, supports loading/error/empty states and exporting absences to an iCal file for calendar integration.


## Features
- **Absence List**: Displays a list of absences with member name, type, period, member note (if available), status (Requested, Confirmed, Rejected) and admitter note (if available).
- **Pagination**: Shows the first 10 absences with infinite scroll to load more.
- **Total Count**: Displays the total number of absences.
- **Filtering**: Filter absences by type (e.g. sickness, vacation) and date range.
- **UI States**:
  - Loading state while fetching data.
  - Error state if data loading fails.
  - Empty state if no absences are found (initially or after filtering).
- **Calendar Integration**: Export absences to an iCal (.ics) file for import into mail/calendar apps.
- **State Management**: Uses Riverpod for efficient, testable state management.
- **Tests**: Includes unit tests for the repository and widget tests for UI components.
- **Code Quality**: Follows clean code principles with linting via `flutter_lints`.


## Prerequisites
- Flutter SDK: Version 3.0.0 or higher
- Dart: Version 3.0.0 or higher
- Code editor (VS Code, Android Studio)
- Git for cloning the repository


## Project Structure
- lib/
  -  core/              # constants, utils
  -  data/              # repositories, services
  -  domain/            # models
  -  presentation/      # screens, widgets and Riverpod providers


## Setup
1. **Clone the Repository**:
   git clone <https://github.com/hemantchauhan/absence_manager.git>
   cd absence_manager

2. **Install Dependencies**:
   Run the following to install required packages:
   -  flutter pub get

3. **Run the App**:
   Start the app on a connected device or emulator:
   -  flutter run


## Running Tests
- Unit and widget tests are included for the Notifier and UI components.
- Run tests with:
  - flutter test


  ## Dependencies
- `flutter_riverpod`: For state management.
- `intl`: For date formatting.
- `ical`, `path_provider`, `share_plus`: For iCal export (bonus feature).
- `flutter_lints`: For code linting.
- `flutter_test`: For testing.


## Notes
- The app assumes `absences.json` follows the specified structure. Adjust the `Absence.fromJson` method if the JSON format differs.
- The iCal export generates a `.ics` file and shares it via the system's share dialog.

## Assumptions
- JSON data is loaded from assets for simplicity, simulating a backend.
- Absence types are limited to `sickness` and `vacation` (extendable via `AbsenceType` enum).
- Pagination is implemented in-memory by slicing the filtered list.

## Future Improvements
- Add share button to share generated iCal file.
- Add integration tests for the full app flow.

## License
- This project is for demonstration purposes as part of a coding challenge.

## Author
Hemant Chauhan
Senior Flutter Developer