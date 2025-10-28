
# IrrigoTrack Blueprint

## Overview

IrrigoTrack is a Flutter application designed to help farmers and agricultural businesses manage their vehicle and machinery assets. The application has two main components: a user-facing app and an admin app. The user app allows users to view and search for vehicles and machines, while the admin app provides a dashboard for managing these assets, including adding, editing, and deleting them.

## Implemented Features

*   **User App**:
    *   **Tabbed Navigation**: A new `HomeScreen` with a `TabBar` for easy switching between "Vehicles" and "Machines".
    *   **Asset Lists**: The `VehicleListScreen` and `MachineListScreen` display assets from Firestore in a clear, card-based layout.
    *   **Advanced Search**: Users can search for assets by `departmentNumber`, `make`, `model`, `location`, or `engineNumber` within each list.
    *   **Detail Views**: Tapping an asset opens a dedicated detail screen (`VehicleDetailScreen` or `MachineDetailScreen`) to show all relevant information.
    *   **Modernized UI**: The asset list items have been redesigned into modern `Card` widgets, incorporating `FontAwesome` icons and improved typography for better readability.
*   **Admin App**: An admin-facing application that provides a dashboard for managing vehicles and machines. Admins can add, edit, and delete assets.
*   **Authentication**: The admin app has a secure login system to ensure that only authorized users can access the dashboard.
*   **Real-time Database**: The application uses Cloud Firestore as a real-time database to store and sync vehicle and machine data.

## Current Plan

The following changes have been implemented to enhance the user-facing application:

*   **Replaced User Dashboard**: The old `UserDashboardScreen` has been replaced with a more dynamic `HomeScreen` featuring a tabbed interface.
*   **Created List and Detail Screens**: New screens have been built to display lists of vehicles and machines, and to show detailed information for each asset.
*   **Improved UI/UX**: The user interface for displaying assets has been significantly improved with a modern card design, better visual hierarchy, and intuitive navigation to detail pages.
*   **Streamlined Navigation**: The application's wrapper now directs authenticated users to the new, more functional `HomeScreen`.
*   **Expanded Search**: The search functionality in both the vehicle and machine lists has been upgraded to allow filtering by department number, make, model, location, and engine number.
*   **Code Cleanup**: Removed the obsolete `user_dashboard_screen.dart` file.

