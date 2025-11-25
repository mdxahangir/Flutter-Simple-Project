# Invoice App - Flutter with GetX

A complete Flutter invoice application with user authentication, customer management, and professional UI built using GetX state management.

![Flutter](https://img.shields.io/badge/Flutter-3.19+-blue.svg)
![GetX](https://img.shields.io/badge/GetX-4.6.6-green.svg)
![Dart](https://img.shields.io/badge/Dart-3.0+-red.svg)

## 📱 Features

- 🔐 **User Authentication** - Secure login with token management
- 👥 **Customer Management** - Complete customer list with details
- 🔍 **Smart Search** - Real-time search with debounce
- 📄 **Pagination** - Efficient data loading (20 items per page)
- 🖼️ **Image Handling** - Cached network images with placeholders
- 📱 **Professional UI** - Modern, user-friendly interface
- 🔄 **Pull-to-Refresh** - Easy data refreshing
- 🚨 **Error Handling** - User-friendly error messages
- 💾 **Local Storage** - Automatic session management

## 🛠️ Tech Stack

- **Flutter** - Cross-platform framework
- **GetX** - State management, dependency injection, and routing
- **HTTP** - API communication
- **Cached Network Image** - Efficient image loading
- **Shared Preferences** - Local data storage

## 📁 Project Structure

```
lib/
├── main.dart                    # App entry point
├── app_binding.dart            # Dependency injection
├── app_pages.dart              # Routing configuration
├── core/
│   └── app_constants.dart      # Constants and configurations
├── models/
│   ├── user_model.dart         # User data model
│   └── customer_model.dart     # Customer data model
├── services/
│   ├── api_service.dart        # API service layer
│   └── storage_service.dart    # Local storage service
├── controllers/
│   ├── auth_controller.dart    # Authentication logic
│   └── customer_controller.dart # Customer management logic
└── views/
    ├── login_screen.dart       # Login UI
    └── customers_screen.dart   # Customer list UI
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.19.0 or higher
- Dart 3.0 or higher
- Android Studio/VSCode with Flutter extension

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/your-username/invoice-app.git
   cd invoice-app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   flutter run
   ```

### API Configuration

The app uses the following API endpoints:

```dart
Base URL: "https://www.pqstec.com/InvoiceApps/Values/"
Image Base URL: "https://www.pqstec.com/InvoiceApps/"

Endpoints:
- Login: LogIn?UserName=admin@gmail.com&Password=admin1234&ComId=1
- Customer List: GetCustomerList?searchquery&pageNo=1&pageSize=20&SortyBy=Balance
```

### Default Credentials

```dart
Email: admin@gmail.com
Password: admin1234
Company ID: 1
```

## 📸 Screenshots

| Login Screen | Customer List | Customer Details |
|--------------|---------------|------------------|
| <img src="screenshots/login.png" width="250"> | <img src="screenshots/customer_list.png" width="250"> | <img src="screenshots/customer_details.png" width="250"> |

## 🎯 Usage

### Authentication
- Automatic login with default credentials
- Secure token-based authentication
- Session persistence across app restarts

### Customer Management
- Browse customer list with pagination
- Search customers by name, email, or phone
- View customer details with balance information
- Professional card-based UI

### Features
- **Pull to Refresh**: Swipe down to refresh customer list
- **Infinite Scroll**: Automatic loading of more data
- **Error Handling**: User-friendly error messages
- **Image Caching**: Efficient image loading with caching

## 🔧 Configuration

### Environment Setup
Make sure your Flutter environment is properly set up:

```bash
flutter doctor
```

### Build for Production
```bash
flutter build apk --release
# or
flutter build ios --release
```

## 📚 API Documentation

### Authentication
```dart
POST: LogIn?UserName=email&Password=password&ComId=1
Response: {
  "success": true,
  "data": {
    "token": "auth_token",
    "userName": "admin",
    "email": "admin@gmail.com",
    "comId": 1
  }
}
```

### Customer List
```dart
GET: GetCustomerList?searchquery=&pageNo=1&pageSize=20&SortyBy=Balance
Response: {
  "success": true,
  "data": {
    "customers": [...],
    "currentPage": 1,
    "totalPages": 5,
    "totalCount": 100,
    "hasNext": true
  }
}
```

## 🏗️ Architecture

This project follows the **MVC (Model-View-Controller)** architecture with GetX:

- **Models**: Data structures and business objects
- **Views**: UI components and screens
- **Controllers**: Business logic and state management
- **Services**: External API and storage operations

### Key Design Patterns
- **Dependency Injection**: Using GetX for service management
- **Reactive Programming**: Observable state with GetX
- **Separation of Concerns**: Clear separation between UI, business logic, and data

## 🎨 UI/UX Features

- **Responsive Design**: Works on different screen sizes
- **Loading States**: Professional loading indicators
- **Empty States**: User-friendly empty list handling
- **Error States**: Clear error messages with retry options
- **Smooth Animations**: Pleasant user interactions

## 🔒 Security Features

- Secure token storage
- Automatic token refresh
- API authentication headers
- Input validation

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  get: ^4.6.6
  http: ^1.1.0
  cached_network_image: ^3.3.0
  shared_preferences: ^2.2.2

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^2.0.0
```

## 🤝 Contributing

We welcome contributions! Please feel free to submit pull requests, report bugs, or suggest new features.

### Contribution Guidelines
1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🐛 Troubleshooting

### Common Issues

1. **API Connection Failed**
   - Check internet connection
   - Verify API endpoints are accessible

2. **Build Errors**
   - Run `flutter clean`
   - Run `flutter pub get`
   - Ensure Flutter SDK is up to date

3. **Authentication Issues**
   - Verify credentials
   - Check token storage permissions

## 📞 Support

If you have any questions or need help with setup, please open an issue or contact the development team.

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- GetX team for the excellent state management solution
- PQSTec for providing the API

---

**Made with ❤️ using Flutter & GetX**
