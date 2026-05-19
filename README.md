# Medicine Order Tracker

A modern Flutter application for tracking medicine orders.

## Features
- **Home Screen:** Displays a clean list of medicine orders.
- **Order Details:** Detailed view including delivery address and a visual status timeline.
- **Search:** Filter orders by medicine name or order ID.
- **Pull-to-Refresh:** Simulate fetching new data from the mock service.
- **Status Timeline:** Visual progression from Ordered to Delivered.

## Architecture
This app follows a clean architecture using the **Provider** package for state management.
- `models/`: Contains the data models.
- `services/`: Simulates an API call with local JSON data.
- `providers/`: Handles state management and search logic.
- `screens/`: Contains the Home and Detail screens.
- `widgets/`: Reusable UI components.

## How to run
1. Ensure you have Flutter installed on your machine.
2. Clone or download this project.
3. Open a terminal in the project directory (`c:\Users\shanu\OneDrive\Desktop\health`).
4. Run `flutter pub get` to install dependencies (`provider`, `intl`).
5. Run `flutter run` to launch the app on an emulator or connected device.
