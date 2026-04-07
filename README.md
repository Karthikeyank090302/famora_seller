# Farmora Seller App 🌾

Part of the **Farmora Project** — the seller-facing companion to the Farmora user/buyer app.

## Overview

Farmora Seller enables farmers to:
- **Sell directly** to buyers without middlemen
- **Manage products** — add, edit stock, remove listings
- **Track orders** — accept, process, mark as delivered
- **View reviews** — read customer feedback per product
- **Analytics** — revenue trends, category breakdown, product performance
- **Profile** — farm details, account settings

## Project Structure

```
lib/
├── main.dart                          # App entry, MaterialApp, routes
├── utils/
│   └── colors.dart                    # AppColors — matches user app palette
├── models/
│   └── data.dart                      # SellerProduct, SellerOrder, ProductReview + MockData
└── screen/
    ├── auth/
    │   ├── seller_login_screen.dart   # Seller login (mirrors user app login)
    │   └── seller_register_screen.dart
    ├── dashboard/
    │   └── dashboard_screen.dart      # Main home + bottom nav host
    ├── products/
    │   └── products_screen.dart       # List, add, edit stock, remove products
    ├── orders/
    │   └── seller_orders_screen.dart  # Tabbed orders (All/Pending/Processing/Delivered)
    ├── reviews/
    │   └── reviews_screen.dart        # Customer reviews with rating summary
    ├── analytics/
    │   └── analytics_screen.dart      # Revenue charts, category bars, product table
    └── profile/
        └── seller_profile_screen.dart # Farm & account info, settings, logout
```

## Screens

| Screen | Description |
|--------|-------------|
| Login | Seller sign-in with Farmora branding |
| Register | Full farm + personal details onboarding |
| Dashboard | Stats, quick actions, low-stock alerts, recent orders |
| Products | Grid/list view with stock badges, edit/remove actions |
| Add Product | Bottom sheet form — name, category, unit, price, stock, description |
| Orders | Tabbed by status, accept/reject/deliver actions |
| Reviews | Rating summary + individual review cards |
| Analytics | Bar chart, category progress bars, product performance table |
| Profile | Farm info, account details, settings menu, logout |

## Design System

Uses the **same design tokens** as the Farmora user app:
- `AppColors.primary` — Deep forest green `#1B5E20`
- `AppColors.secondary` — Amber gold `#F9A825`
- `AppColors.background` — Soft green-tinted white `#F6FAF4`
- `borderRadius: 14–18px` on cards and inputs
- Consistent `appBarTheme`, `elevatedButtonTheme`, `cardTheme`

## Getting Started

```bash
flutter pub get
flutter run
```

Supports **iOS**, **Android**, and **Web** (Flutter cross-platform).
