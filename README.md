# E-Commerce App

A Flutter e-commerce application with Firebase authentication, DummyJSON API integration, shopping cart, and Stripe payment processing.

## Features

### ✅ Authentication (Login/Registration)
- Firebase Auth for user authentication (Email/Password)
- Login and Registration screens
- Session persistence (users stay logged in after app restarts)

### ✅ Product Listing
- DummyJSON API integration for fetching products
- Product display with name, price, thumbnail, and rating
- Pagination support (30 products per page)
- Infinite scroll for loading more products

### ✅ Shopping Cart
- Add products to cart
- View and edit cart (adjust quantity or remove items)
- Cart data persists locally (survives app restarts)
- Real-time cart badge showing item count

### ✅ Checkout
- Stripe integration for payment processing (test mode)
- Order summary display
- Success page on payment completion
- Error handling for failed payments

### ✅ UI/UX
- Clean and user-friendly interface
- Material Design 3
- Responsive grid layout for products
- Pull-to-refresh on product listing

## Setup Instructions

### Prerequisites
- Flutter SDK (3.8.1 or higher)
- Android Studio / VS Code with Flutter extension
- Firebase CLI
- Node.js (for Firebase CLI)

### 1. Clone the Repository
```bash
git clone <repository-url>
cd ecommerce_app
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Firebase Configuration

#### Option A: Using FlutterFire CLI (Recommended)
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login to Firebase
firebase login

# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase
flutterfire configure
```

This will automatically:
- Create a Firebase project (or select existing one)
- Register Android/iOS apps
- Download configuration files
- Generate `firebase_options.dart`

#### Option B: Manual Configuration
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project or select existing one
3. Add Android app:
   - Package name: `com.example.ecommerce_app`
   - Download `google-services.json`
   - Place it in `android/app/`
4. Add iOS app (if needed):
   - Bundle ID: `com.example.ecommerceApp`
   - Download `GoogleService-Info.plist`
   - Place it in `ios/Runner/`
5. Enable Email/Password authentication in Firebase Console

### 4. Stripe Configuration (Optional)

The app currently uses a simulated payment flow. To integrate real Stripe payments:

1. Get your Stripe API keys from [Stripe Dashboard](https://dashboard.stripe.com/)
2. Update checkout logic in `lib/screens/checkout_screen.dart`
3. Set up a backend server to create payment intents
4. Add Stripe publishable key to your app

### 5. Run the App

```bash
# Run on connected device/emulator
flutter run

# Or for specific platform
flutter run -d android
flutter run -d ios
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── firebase_options.dart     # Firebase configuration
├── models/
│   ├── product.dart          # Product model
│   └── cart_item.dart        # Cart item model
├── providers/
│   ├── cart_provider.dart    # Cart state management
│   └── product_provider.dart # Product state management
├── services/
│   ├── auth_service.dart     # Firebase authentication
│   └── api_service.dart      # DummyJSON API integration
└── screens/
    ├── login_screen.dart     # Login page
    ├── register_screen.dart  # Registration page
    ├── home_screen.dart      # Product listing
    ├── cart_screen.dart      # Shopping cart
    ├── checkout_screen.dart  # Checkout process
    └── success_screen.dart   # Order confirmation
```

## API Details

### DummyJSON API
- **Base URL**: `https://dummyjson.com`
- **Endpoint**: `/products?limit=30&skip=0`
- **Pagination**: Use `limit` and `skip` parameters

Example response:
```json
{
  "products": [
    {
      "id": 1,
      "title": "Product 1",
      "price": 10,
      "rating": 4.5,
      "thumbnail": "image_url",
      "description": "Product description"
    }
  ],
  "total": 100,
  "skip": 0,
  "limit": 30
}
```

## Dependencies

```yaml
dependencies:
  firebase_core: ^3.6.0
  firebase_auth: ^5.3.1
  provider: ^6.1.2
  http: ^1.2.2
  flutter_stripe: ^11.1.0
  shared_preferences: ^2.3.2
```

## Testing

### Test Accounts
Create test accounts using the registration screen with any valid email format.

### Test Payment
The app is configured for Stripe test mode. Use test card numbers:
- Success: 4242 4242 4242 4242
- Decline: 4000 0000 0000 0002

## Known Issues & Limitations

1. **Firebase Configuration**: You need to configure Firebase with your own project credentials
2. **Stripe Integration**: Currently uses simulated payment flow. Real Stripe integration requires backend setup
3. **Image Loading**: Product images from DummyJSON API may occasionally fail to load

## Future Enhancements

- [ ] Product search and filtering
- [ ] Order history
- [ ] User profile management
- [ ] Wishlist functionality
- [ ] Product reviews and ratings
- [ ] Push notifications
- [ ] Multiple payment methods
- [ ] Shipping address management

## Troubleshooting

### Firebase Initialization Error
If you see Firebase initialization errors, ensure you've:
- Configured Firebase using FlutterFire CLI
- Added google-services.json (Android) or GoogleService-Info.plist (iOS)
- Enabled Email/Password authentication in Firebase Console

### Build Errors
```bash
flutter clean
flutter pub get
flutter run
```

### Cart Not Persisting
Check that shared_preferences package is properly installed and permissions are granted.

## License

This project is created for assessment purposes.

## Support

For issues or questions, please create an issue in the repository.
