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
- **Calendar Integration**: Export absences to an iCal (.ics) file for import into calendar apps.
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