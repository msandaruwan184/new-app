# TechDash

TechDash is a production-ready Flutter e-commerce app built with Riverpod, Firebase, GoRouter, and Stripe. The app includes user and admin flows, realtime data via Firestore, and a clean architecture structure that is easy to extend.

## ✨ Features

- Email/password authentication
- Role-based routing (user vs admin)
- Product browsing, search, favorites
- Cart, checkout, and order history
- Address management
- Admin dashboard with sales analytics
- Stripe PaymentSheet with Google Pay

## 🧱 Architecture

Feature-first clean architecture:

```
lib/
 ├── app/
 ├── core/
 ├── features/
 │   ├── auth/
 │   ├── products/
 │   ├── cart/
 │   ├── favorites/
 │   ├── checkout/
 │   ├── address/
 │   ├── orders/
 │   └── admin/
 └── main.dart
```

## ✅ Setup

1. **Install Flutter**
   - Use the latest stable channel and run `flutter doctor`.

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase**
   - Create a Firebase project.
   - Add Android/iOS apps.
   - Download `google-services.json` and `GoogleService-Info.plist`.
   - Run `flutterfire configure` if you use the FlutterFire CLI.
   - Enable **Auth**, **Firestore**, and **Storage**.

4. **Configure Stripe backend**
   - Create a backend endpoint for `POST /create-payment-intent`.
   - Update the `backendUrl` in `StripeService` (`lib/core/utils/stripe_service.dart`).

5. **Run the app**
   ```bash
   flutter run
   ```

## 🔐 Firestore Collections

- `users/{uid}`
- `products/{productId}`
- `categories/{categoryId}`
- `carts/{uid}/items/{productId}`
- `favorites/{uid}/items/{productId}`
- `addresses/{uid}/items/{addressId}`
- `orders/{orderId}`

## 📌 Notes

- Stripe payments require a secure backend for PaymentIntents.
- Admin role can be set by updating the `role` field in `users/{uid}`.
- The app uses placeholders for product images and names in the cart/order flow. Replace with real product lookups as needed.
