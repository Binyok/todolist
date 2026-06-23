# To-Do List / Task Manager App

This is a comprehensive full-stack Flutter application designed to help users manage their tasks efficiently. It includes robust features for task creation, tracking, and organization, along with user authentication and insightful statistics.

## Features

- **User Authentication**: Secure JWT-based login and registration, connecting to a REST API backend.
- **Task Management (CRUD)**:
    - Create, Read, Update, and Delete tasks.
    - Each task includes a title, description, deadline, priority level (Low, Medium, High), and category (Work, Personal, Shopping, Health, Study, Other).
- **Smart Filtering & Sorting**:
    - Filter tasks by status (all, active, completed) and category.
    - Sort tasks by deadline, priority, title, or creation date.
    - Full-text search functionality for tasks.
- **Calendar View**:
    - Interactive monthly calendar with visual indicators for task deadlines.
    - View tasks due on a specific day with priority, category, and overdue badges.
- **Statistics Dashboard**:
    - Comprehensive analytics including overall task completion rate.
    - Metrics for overdue, due-soon, and tasks for the current week.
    - Priority distribution and task breakdown by category.
    - Dynamic productivity tips based on user performance.
- **Push Notifications**:
    - Scheduled local notifications to remind users of upcoming task deadlines.
- **Onboarding Flow**:
    - Engaging animated splash screen.
    - Two-page onboarding experience guiding users through the app's features.
    - Seamless transition to login/registration.
- **Modern UI/UX**:
    - Implemented with Material 3 design principles.
    - Utilizes the Poppins font for a clean and modern look.
    - Intuitive visual warnings for overdue and due-soon tasks.

## Getting Started

### Prerequisites

- Flutter SDK installed.
- A running backend server (assumed to be on `http://localhost:3000`).

### Installation

1. Clone the repository:
    ```bash
    git clone https://github.com/Binyok/todolist.git
    cd todolist
    ```
2. Install dependencies:
    ```bash
    flutter pub get
    ```
3. Run the application:
    ```bash
    flutter run
    ```

## Project Structure

- `lib/`: Contains all the Dart source code for the application.
    - `api_service.dart`: Handles communication with the backend API.
    - `auth_service.dart`: Manages user authentication state and JWT tokens.
    - `task.dart`: Defines the Task data model and categories.
    - `task_list_screen.dart`: Displays the main task list, calendar, and overview.
    - `task_detail_screen.dart`: Form for creating and editing tasks.
    - `task_view_screen.dart`: Detailed view of a single task.
    - `login_screen.dart`: User login interface.
    - `register_screen.dart`: User registration interface.
    - `onboarding_screen.dart`: Initial app walkthrough.
    - `splas_screen.dart`: Animated splash screen.
    - `calender_screen.dart`: Calendar view for tasks.
    - `statistics_screen.dart`: Displays task statistics and productivity insights.
    - `notification_service.dart`: Manages local push notifications.
- `gambar/`: Stores application assets like logos and images.
- `fonts/`: Contains custom fonts used in the application.

## Dependencies

The `pubspec.yaml` file lists the following key dependencies:
- `flutter_local_notifications`: For scheduling local notifications.
- `timezone`: For timezone-aware notifications.
- `percent_indicator`: For displaying circular progress indicators.
- `google_fonts`: To easily use Google Fonts in the app.
- `provider`: For state management.
- `shared_preferences`: For local data storage (e.g., JWT token).
- `http`: For making HTTP requests to the backend.
- `smooth_page_indicator`: For onboarding screen page indicators.
- `intl`: For internationalization and date formatting.
- `table_calendar`: For the interactive calendar view.

