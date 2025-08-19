# Made in Canada 🇨🇦

A Flutter mobile application that helps users identify Canadian-made products through AI-powered image recognition and provides a comprehensive database of Canadian alternatives.

## Overview

**Made in Canada** is designed to support Canadian businesses and help consumers make informed purchasing decisions. The app combines cutting-edge AI technology with a curated database of Canadian products to promote local manufacturing and reduce dependency on foreign goods.

## Features

### 📸 Product Scanner
- **AI-Powered Recognition**: Uses OpenAI's GPT-4 Vision to identify products from camera photos
- **Country Origin Detection**: Automatically determines the likely country of manufacture
- **Visual Feedback**: Color-coded results (Green for Canadian, Red for US, Orange for other countries)
- **Smart Suggestions**: Directs users to Canadian alternatives when scanning non-Canadian products

### 🔍 Find Canadian Products
- **Comprehensive Database**: Extensive catalog of Canadian-made products organized alphabetically
- **Advanced Search**: Search by product name with real-time filtering
- **Category Filtering**: Filter products by tags (dairy, snacks, beverages, etc.)
- **Smart Indicators**: Visual cues for products that may have non-Canadian variants
- **Performance Optimized**: Lazy loading and caching for smooth browsing experience

### 💝 Support the App
- **In-App Purchases**: Multiple tip tiers to support development and server costs
- **RevenueCat Integration**: Secure payment processing through Apple/Google stores
- **Transparent Messaging**: Clear communication about how support helps maintain the service

### 🔄 Smart App Management
- **Session Tracking**: Monitors app usage and prompts for reviews at appropriate intervals
- **In-App Reviews**: Integrated review prompts to gather user feedback
- **State Management**: Persistent navigation and user preferences

## Technical Stack

### Frontend
- **Framework**: Flutter 3.2.2+
- **Language**: Dart
- **State Management**: Provider pattern with ChangeNotifier
- **UI**: Material Design 3 with custom theming

### Backend & Services
- **AI Service**: OpenAI GPT-4 Vision API for image recognition
- **Payments**: RevenueCat + Purchases Flutter for in-app purchases
- **Storage**: SharedPreferences for local data persistence
- **Camera**: Camera plugin with permission handling

### Key Dependencies
- `camera: ^0.10.0+2` - Camera functionality and image capture
- `provider: ^6.1.2` - State management across the app
- `purchases_flutter: ^6.17.0` - In-app purchase handling
- `http: ^0.13.3` - API communication with OpenAI
- `permission_handler: ^10.4.3` - Camera permission management
- `shared_preferences: ^2.2.2` - Local data storage
- `in_app_review: ^2.0.8` - App store review prompts
- `flutter_dotenv: ^5.1.0` - Environment variable management

## Architecture

The app follows a clean, modular architecture:

```
lib/
├── main.dart           # App entry point, navigation, and app state
├── camera.dart         # Camera functionality and AI integration
├── find_products.dart  # Product search and filtering interface
├── products.dart       # Product database and data models
└── tip.dart           # In-app purchase and support functionality
```

### Key Components
- **MyAppState**: Global app state management with session tracking
- **NavigationNotifier**: Bottom navigation state management
- **ProductInfo**: Data model for AI-recognized products
- **Product**: Data model for the Canadian products database

## Installation & Setup

### Prerequisites
- Flutter SDK 3.2.2 or higher
- Dart SDK
- iOS 11.0+ / Android API level 21+
- Valid OpenAI API key
- RevenueCat account for in-app purchases

### Development Setup

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd mic
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Environment Variables**
   ```bash
   cp .env.example .env
   ```
   Then edit `.env` and add your actual API keys:
   - `OPENAI_API_KEY`: Your OpenAI API key for image recognition
   - `REVENUECAT_API_KEY`: Your RevenueCat API key for in-app purchases

4. **Set up platform-specific configurations**
   
   **iOS:**
   - Camera usage description in `Info.plist`
   - In-app purchase capabilities in Xcode
   
   **Android:**
   - Camera permissions in `AndroidManifest.xml`
   - Internet permissions for API calls

5. **Run the application**
   ```bash
   flutter run
   ```

## Usage

1. **Scanning Products**: Open the app and use the camera to scan any product. The AI will identify the product and its country of origin.

2. **Finding Alternatives**: Browse the extensive database of Canadian products using the search functionality and category filters.

3. **Supporting Development**: Use the tip feature to support ongoing development and server maintenance.

## Product Database

The app includes a comprehensive database of Canadian products across multiple categories:
- **Dairy & Eggs**: Cheese, milk, yogurt, butter
- **Beverages**: Coffee, tea, juices, water
- **Snacks & Treats**: Chips, cookies, candy, chocolate
- **Pantry Staples**: Flour, sugar, oil, condiments
- **Frozen Foods**: Ice cream, vegetables, meals
- **Fresh Products**: Bread, meat, produce

Products are marked with indicators for:
- ✅ Always Canadian-made
- ⚠️ May have non-Canadian variants

## Contributing

This app promotes Canadian manufacturing and supports local businesses. The product database is continuously updated to include new Canadian-made products and brands.

## Privacy & Data

- Camera images are processed by OpenAI's API for product identification
- No images are stored locally or on servers
- Session data and preferences are stored locally using SharedPreferences
- In-app purchases are processed securely through platform stores

## Security

- API keys are stored in environment variables using `flutter_dotenv`
- The `.env` file is gitignored to prevent accidental commits of sensitive data
- Use `.env.example` as a template for setting up your environment variables

## Version

Current version: 1.3.0+1

## Support

If you encounter any issues or have suggestions for Canadian products to add to the database, please reach out through the app's support feature.
