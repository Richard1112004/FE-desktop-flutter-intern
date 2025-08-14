# Desktop Management Application

A comprehensive Flutter desktop application for managing customers, orders, and products with a modern, responsive UI.

## 🚀 Features

### 📊 Dashboard

- Order summary statistics
- Recent orders overview
- Real-time data visualization

### 👥 Customer Management

- View all customers with search functionality
- Detailed customer profiles
- Customer order history
- Payment tracking per product
- Order status filtering (All, Pending, Shipped, Cancelled)

### 📦 Order Management

- Complete order lifecycle management
- Order status updates (Pending, Shipped, Cancelled)
- Order details with product information
- Search orders by ID or customer email
- Tab-based filtering by order status

### 🛍️ Product Management

- Product catalog with variants
- Product details and pricing
- Inventory tracking
- Product image management

### 💳 Payment System

- Installment plan tracking
- Payment status monitoring (Paid, Pending, Overdue)
- Payment history per product

## 🛠️ Technology Stack

- **Framework**: Flutter 3.8.1+
- **Platform**: Desktop (Windows, macOS, Linux)
- **State Management**: StatefulWidget with setState
- **HTTP Client**: http package
- **Local Storage**: SharedPreferences
- **Environment Config**: flutter_dotenv
- **Window Management**: bitsdojo_window

## 📋 Prerequisites

- Flutter SDK 3.8.1 or higher
- Dart SDK
- Desktop development setup for your platform:
  - **Windows**: Visual Studio with C++ development tools
  - **macOS**: Xcode
  - **Linux**: C++ build tools

## 🔧 Installation

1. **Clone the repository**

   ```bash
   git clone <repository-url>
   cd desktop
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Environment Configuration**

   - Create a `.env` file in the root directory
   - Add your API base URL:
     ```
     BASE_URL=https://your-api-endpoint.com/api/v1
     ```

4. **Run the application**
   ```bash
   flutter run -d windows  # For Windows
   flutter run -d macos    # For macOS
   flutter run -d linux    # For Linux
   ```

## 📁 Project Structure

```
lib/
├── api/                    # API service layers
│   ├── auth/              # Authentication services
│   ├── customer/          # Customer management APIs
│   └── orders/            # Order management APIs
├── customer/              # Customer management screens
│   ├── customer_detail.dart
│   └── customer_management.dart
├── model/                 # Data models
│   ├── order/            # Order-related models
│   ├── payment/          # Payment models
│   ├── products/         # Product models
│   └── user/             # User models
├── order_management/      # Order management screens
│   ├── order_detail.dart
│   └── order_management.dart
├── product/               # Product management screens
│   ├── add_product.dart
│   ├── product_detail.dart
│   └── product_management.dart
├── side_bar/              # Navigation sidebar
│   └── side_bar.dart
├── dash_board.dart        # Main dashboard
├── login_screen.dart      # Authentication screen
├── main.dart             # Application entry point
└── splash_screen.dart    # Loading screen
```

## 🔗 API Integration

The application integrates with a REST API providing:

### Authentication

- Token-based authentication
- Secure API calls with Bearer tokens

### Customer Endpoints

- `GET /user/all` - Fetch all customers
- `GET /user/{id}` - Get customer details
- `GET /orders/all/{userId}` - Get customer orders
- `GET /orders/products/{orderId}` - Get order products
- `GET /payment/{installmentPlanId}` - Get payment history

### Order Endpoints

- `GET /orders/summarize` - Order statistics
- `GET /orders/today` - Today's orders
- `GET /orders/recent` - Recent orders
- `GET /orders/all-details` - All order details
- `PUT /orders/{orderId}/status` - Update order status
- `GET /orders/order-details/{orderId}` - Order details

## 🎨 UI/UX Features

### Design Elements

- Modern Material Design interface
- Responsive layout for different screen sizes
- Consistent color scheme and typography
- Tab-based navigation for easy content filtering

### User Experience

- Loading states with progress indicators
- Error handling with retry mechanisms
- Search functionality across all modules
- Real-time data refresh capabilities
- Expandable lists for detailed information

### Navigation

- Persistent sidebar navigation
- Breadcrumb navigation
- Back button support
- Tooltip guidance

## 📊 Data Management

### State Management

- Local state management using StatefulWidget
- Cached data for improved performance
- Automatic data refresh on user actions

### Data Models

- **UserInfo**: Basic customer information
- **UserFullInfo**: Detailed customer profile
- **OrderInfo**: Order details and status
- **Product**: Product information and pricing
- **Payment**: Payment records and status

### Caching Strategy

- Payment data caching for performance
- Cache invalidation on refresh actions
- Optimistic UI updates

## 🔒 Security Features

- Secure token storage using SharedPreferences
- API authentication with Bearer tokens
- Error handling without exposing sensitive data
- Input validation and sanitization

## 🚀 Performance Optimizations

- Lazy loading of payment data
- Efficient list rendering with ListView.builder
- Image caching for product photos
- Minimal API calls with smart caching

## 🐛 Error Handling

- Comprehensive try-catch blocks
- User-friendly error messages
- Retry mechanisms for failed operations
- Fallback UI states for error conditions

## 🔄 Development Workflow

### Running in Development

```bash
flutter run -d windows --debug
```

### Building for Production

```bash
flutter build windows --release
flutter build macos --release
flutter build linux --release
```

### Running Tests

```bash
flutter test
```

## 📱 Platform-Specific Features

### Windows

- Native window controls
- Custom window sizing and positioning
- Windows-specific UI adaptations

### macOS

- macOS design guidelines compliance
- Native navigation patterns

### Linux

- GTK integration
- Linux desktop environment support

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 📞 Support

For support and questions:

- Create an issue in the repository
- Contact the development team
- Check the documentation for common issues

## 🔮 Future Enhancements

- [ ] Real-time notifications
- [ ] Advanced analytics dashboard
- [ ] Export functionality (PDF, Excel)
- [ ] Bulk operations for orders
- [ ] Advanced search and filtering
- [ ] Multi-language support
- [ ] Dark mode theme
- [ ] Offline mode capabilities

---

Built with ❤️ using Flutter
