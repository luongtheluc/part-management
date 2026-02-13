# Project Blueprint

## Overview

This is a Flutter-based ERP dashboard application. It provides a central hub for accessing various business modules like HR, CRM, and Inventory. The application is designed to be multilingual, with initial support for English and Vietnamese.

## Features

*   **Dashboard:** A grid-based dashboard providing quick access to different ERP modules.
*   **Localization:** The application supports English and Vietnamese languages.
*   **Authentication:** A simple login screen to secure the application.
*   **Navigation:** The application uses the `go_router` package for declarative routing.
*   **Product Brands:** A page to manage product brands.
*   **Product Categories:** A page to manage product categories.
*   **Service Management:** A page to manage services.
*   **Component Management:** A page to manage components for washing machines and dryers.

## Project Structure

```
lib
├── core
│   ├── config
│   │   └── app_router.dart
│   └── theme
│       └── app_theme.dart
├── features
│   ├── auth
│   │   └── presentation
│   │       └── screens
│   │           └── login_screen.dart
│   ├── brands
│   │   ├── domain
│   │   │   └── entities
│   │   │       └── brand.dart
│   │   └── presentation
│   │       └── screens
│   │           └── brand_screen.dart
│   ├── categories
│   │   ├── domain
│   │   │   └── entities
│   │   │       └── category.dart
│   │   └── presentation
│   │       └── screens
│   │           └── category_screen.dart
│   ├── components
│   │   ├── domain
│   │   │   └── entities
│   │   │       └── component.dart
│   │   └── presentation
│   │       └── screens
│   │           └── component_screen.dart
│   ├── services
│   │   ├── domain
│   │   │   └── entities
│   │   │       └── service.dart
│   │   └── presentation
│   │       └── screens
│   │           └── service_screen.dart
│   └── dashboard
│       └── presentation
│           └── screens
│               └── dashboard_screen.dart
├── l10n
│   ├── app_en.arb
│   ├── app_localizations.dart
│   ├── app_localizations_en.dart
│   ├── app_localizations_vi.dart
│   └── app_vi.arb
└── main.dart
```

## Current Request: Add Component Management Page

### Plan:

1.  **Create a `Component` model** to represent the data. (DONE)
2.  **Create a `ComponentScreen`** to display and manage the components. (DONE)
3.  **Update the localization files** with new text for the components page. (DONE)
4.  **Add a new route** in `app_router.dart` for the components page. (DONE)
5.  **Add a new card to the dashboard** to navigate to the new page. (DONE)
6.  **Update the `blueprint.md`** file to document the new feature. (DONE)
