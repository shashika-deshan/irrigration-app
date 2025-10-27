# IrrigoTrack Blueprint

## Overview

IrrigoTrack is a comprehensive Flutter application designed to streamline and enhance the management of agricultural irrigation systems. The project consists of two main applications:

1.  **Farmer App:** A mobile application for farmers to monitor and control their irrigation equipment, including vehicles and machinery. It provides real-time status updates and allows for remote operation.
2.  **Admin App:** A web-based dashboard for administrators to manage the master data of the system, including adding, editing, and deleting vehicles and machines.

## Style and Design

The applications follow modern design principles, with a focus on usability and clarity. Key design elements include:

*   **Colors:** A consistent color scheme based on Material Design principles, with a primary color of blue.
*   **Typography:** Clear and readable typography, with a focus on hierarchy and legibility.
*   **Iconography:** Intuitive icons to represent actions and status information.
*   **Layout:** Responsive layouts that adapt to different screen sizes, ensuring a seamless experience on both mobile and web.

## Features

### Farmer App

*   **Real-time Monitoring:** View the live status of all vehicles and machines, including their current activity and location.
*   **Remote Control:** Start, stop, and control irrigation equipment remotely.
*   **Notifications:** Receive alerts for important events, such as when a machine completes its task or requires maintenance.

### Admin App

*   **User Authentication:** Secure login for administrators.
*   **Vehicle Management:** Add, edit, and delete vehicles from the system.
*   **Machine Management:** Add, edit, and delete machines from the system.

## Current Request

**Request:** Create a second app for administration.

**Plan:**

1.  **Create a new entry point** for the admin app (`main_admin.dart`).
2.  **Set up Firebase authentication** to secure the admin app.
3.  **Create data models** for vehicles and machines (`Vehicle.dart`, `Machine.dart`).
4.  **Implement a Firestore service** (`FirestoreService.dart`) to manage the data.
5.  **Build the admin UI** with the following screens:
    *   `LoginScreen.dart`: A screen for administrators to log in.
    *   `AdminDashboard.dart`: The main dashboard with tabs for managing vehicles and machines.
    *   `VehicleManagementScreen.dart`: A screen to list, add, edit, and delete vehicles.
    *   `MachineManagementScreen.dart`: A screen to list, add, edit, and delete machines.
6.  **Create reusable form widgets** (`VehicleEditForm.dart`, `MachineEditForm.dart`) for adding and editing data.