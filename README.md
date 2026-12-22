<div align="right">

**English** · [Bahasa Indonesia](README.id.md)

</div>

# ShopEase: e-commerce app from welcome to payment

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white)](#tech-stack)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white)](#tech-stack)

ShopEase is a shopping app interface built from a Figma design. It covers welcome, register and login, a product home, product detail, cart with coupons, shipping address, checkout summary and payment method selection.

**Product form:** a mobile app for Android and iOS. It is a UI study with sample products, not a store.

## Table of contents

- [Screenshots](#screenshots)
- [Background](#background)
- [Features](#features)
- [Architecture](#architecture)
- [Tech stack](#tech-stack)
- [Testing](#testing)
- [Status](#status)
- [Getting started](#getting-started)
- [Author](#author)

## Screenshots

|   |   |   |   |
|---|---|---|---|
| <img src="assets/screenshots/home_screen.png" alt="ShopEase 1" width="200" /> | <img src="assets/screenshots/detail_screen.png" alt="ShopEase 2" width="200" /> | <img src="assets/screenshots/cart_screen.png" alt="ShopEase 3" width="200" /> | <img src="assets/screenshots/checkout_screen.png" alt="ShopEase 4" width="200" /> |

Demo video: [Instagram](https://www.instagram.com/p/CzThPV3Svl1/)

## Background

Turning a Figma file into Flutter widgets is daily work for a mobile developer. This project follows one design closely across eight screens and keeps the dependencies down to Google Fonts.

## Features

**Account**
- Welcome, register and login with Remember me.

**Shopping**
- Home with products and a dashboard drawer.
- Product detail with quantity and Add to cart.
- Cart with coupon code, subtotal, delivery fee and total.

**Checkout**
- Shipping address with change address.
- Order summary and payment method selection.

## Architecture

```mermaid
flowchart LR
    U["User"] --> S["Flutter screens"]
    S --> W["Shared widgets and theme"]
    S --> D["Sample data in Dart<br/>no back end"]
```

## Tech stack

| Layer | Technology |
| --- | --- |
| Language and framework | Flutter, Dart (SDK `^3.8.0`) |
| Interface | Google Fonts |

## Testing

No project tests yet. The only test is the counter test that `flutter create` generates, and it does not match this app.

## Status

A UI slicing project for practice and portfolio. Screens run on static sample data: there is no back end, real sign-in or payment, and the code is not production ready.

## Getting started

### Requirements

- Flutter 3.32 or a later 3.x release (Dart SDK `^3.8.0`)

### Run

```bash
git clone https://github.com/Rizky28eka/shopease.git
cd shopease
flutter pub get
flutter run
```

## Author

**Rizky Eka Haryadi**  
[GitHub](https://github.com/Rizky28eka) · [LinkedIn](https://www.linkedin.com/in/rizky28eka/) · [Portfolio](https://heyeka.io)
