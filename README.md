# 🌿 Green & Tasty

An iOS mobile application for the **Green & Tasty** restaurants network. The app offers fresh, locally sourced dishes with a focus on health and sustainability.

## 📖 About

Green & Tasty is an educational project designed to demonstrate modern approaches to iOS app development. The application combines convenient table booking, menu browsing, and order management into a unified ecosystem.

### Features

- 🏠 **Home Screen** — restaurant overview, popular dishes, and promotions
- 📅 **Table Booking** — convenient reservation system with time and guest selection
- 🍽️ **Menu** — detailed dish descriptions with photos, prices, and weight information
- 🛒 **Cart** — order management (in development)
- 📋 **My Reservations** — view, edit, and cancel bookings
- ⭐ **Feedback System** — rate service and cuisine after visits
- 👤 **Profile** — account management, password change, profile photo upload
- 🔐 **Authentication** — registration, login, password recovery with verification

## 🛠 Tech Stack

### Core Technologies

- **SwiftUI** — declarative UI framework
- **Swift Concurrency** (async/await, actors) — asynchronous programming
- **MVVM** — architectural pattern
- **Coordinator Pattern** — app navigation

### Networking

- **URLSession** — HTTP requests to REST API
- **Codable** — JSON serialization/deserialization
- **Async/Await** — asynchronous requests

### UI/UX

- **Custom Fonts** (Poppins) — typography
- **AsyncImage** — asynchronous image loading
- **PhotosPicker** — photo selection from gallery
- **Custom Components** — reusable UI components

### Localization

- **String Catalog** (.xcstrings) — localization system

## 📋 Requirements

- **iOS 26.0+**
- **Xcode 26.0+**
- **Swift 6.0+**

## 🚀 Installation & Setup

1. Clone the repository:
https://git.epam.com/epm-edai/project-runs/run-21/team-2/mobile/ios/green-tasty/-/tree/develop?ref_type=heads
git clone https://git.epam.com/epm-edai/project-runs/run-21/team-2/mobile/ios/green-tasty/-/tree/develop?ref_type=heads
cd Green-Tasty

2. Opet terminal and use "$ brew install swiftformat" comand. In case of any questions with Swiftfirmat please folow https://github.com/nicklockwood/swiftformat#command-line-tool
3. Open the project in Xcode:
4. Select target device or simulator
5. Press `Cmd + R` to run the application

> **Note:** The app requires connection to the VPN. Make sure the VPN is accessible.

## 🏗 Architecture

The project follows **MVVM** (Model-View-ViewModel) principles with the **Coordinator** pattern for navigation.

### Project Structure

```
Green-Tasty/
├── Models/              # Data models (Dish, Reservation, User, Location)
├── Views/               # SwiftUI Views
│   ├── Main/           # Main screen
│   ├── Booking/        # Table booking
│   ├── Menu/           # Menu and dish details
│   ├── Reservations/   # Reservation management
│   ├── Profile/        # User profile
│   └── Auth/           # Authentication
├── ViewModels/         # View Models
├── Managers/           # Business logic
│   ├── AuthManager
│   ├── ReservationsManager
│   ├── RestaurantManager
│   ├── ProfileManager
│   └── SessionManager
├── Coordinators/       # Navigation
├── Networking/         # Network layer
├── Components/         # Reusable components
├── Resources/          # Resources (images, fonts)
└── Localizable.xcstrings  # Localization
```

### Key Components

#### Managers

- **SessionManager** — user session and token management
- **ReservationsManager** — reservation operations
- **RestaurantManager** — fetch restaurant and menu data
- **ProfileManager** — user profile management
- **FeedbackManager** — feedback system

#### Coordinators

- **AppCoordinator** — main app coordinator
- **AuthCoordinator** — authentication flow coordinator

#### Factory

- **AppFactory** — view creation with dependencies

## 🌐 Backend API

The app interacts with a REST API:

**Base URL:** `https://restaurant-api-handler-run21-team2-dev-dev.development.krci-dev.cloudmentor.academy`

**API Documentation:** [Swagger UI](https://restaurant-api-handler-run21-team2-dev-dev.development.krci-dev.cloudmentor.academy/swagger-ui/index.html#/)

### Main Endpoints

- `POST /auth/register` — user registration
- `POST /auth/login` — user login
- `POST /auth/reset-password` — password reset
- `GET /restaurants/locations` — restaurant list
- `GET /menu/dishes` — menu
- `POST /reservations` — create reservation
- `GET /reservations` — list reservations
- `PUT /reservations/{id}` — edit reservation
- `DELETE /reservations/{id}` — cancel reservation
- `POST /feedback` — submit feedback

## 🎨 Design

App design is available in Figma:

[🎨 Open in Figma](https://www.figma.com/design/DSjxGSGnCgrHF61dBB6wvu/Restaurant?node-id=53980-35189&t=ZkN73DJl6pvk1v4B-0)

### Color Palette

- **Primary Green** — brand primary color
- **Neutral tones** — background and text colors
- **Semantic colors** — success, error, warning

### Typography

- **Poppins Medium** — headings and accents
- **Poppins Regular** — body text
- **Poppins Light** — secondary information

## 📱 Functionality

### Authentication

- User registration with CAPTCHA
- Sign in
- Password recovery via email
- Code verification
- Automatic token refresh

### Home Screen

- Restaurant list
- Popular dishes
- Detailed restaurant information
- Customer reviews

### Booking

- Restaurant location selection
- Date and time selection
- Guest count specification
- Available tables overview
- Reservation creation

### Reservations

- List of all bookings
- Filter by status
- Edit (up to 30 min before)
- Cancel reservation
- Submit feedback after visit

### Profile

- View and edit user data
- Upload profile photo
- Change password
- Sign out

## 🤝 Development Team

- **Mykyta Yarovoi** — iOS Developer
- **Sofiia Shalamai** — iOS Developer

## 📄 License

This project is proprietary and used for educational purposes.

**© 2026 Green & Tasty. All rights reserved.**

## 🔮 Roadmap

- [ ] Complete cart and ordering functionality
- [ ] Dark mode
- [ ] Language localization

## 📞 Contact

For questions and suggestions, please contact the development team through repository issues.

---

**Made with ❤️ as an educational project**
