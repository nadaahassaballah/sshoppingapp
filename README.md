# 🛍️ Flutter Makeup Shopping App

## 📌 Project Overview
This is a Flutter-based shopping app for makeup and beauty products.  
It includes:
- A static intro screen with custom font and images.
- Sign-up and sign-in forms with validation.
- Smooth animated navigation.
- A shopping home page with products, add-to-cart functionality, and a hot offers section.

---

## ✨ Features

1. **Intro Screen**
   - AppBar with title.
   - Two images (one local, one online).
   - Custom font (bold, colored, custom size).
   - Sign-up and Sign-in buttons.

2. **Sign-Up Form**
   - Full name (first letter uppercase).
   - Email (must contain `@`).
   - Password (at least 6 characters).
   - Confirm password (must match password).
   - Success dialog with navigation to the home screen.

3. **Sign-In Form**
   - Email (must contain `@`).
   - Password (at least 6 characters).
   - Success dialog with navigation to the home screen.

4. **Animated Navigation**
   - Fade-out and fade-in transition from auth screens to home.

5. **Home Screen**
   - AppBar: **Our Products**.
   - Horizontal `PageView` with featured products.
   - `GridView` (2 items per row) with product cards and add-to-cart SnackBar.
   - **Hot Offers** section using `ListView.builder`.

---

## 🚀 Setup Instructions

1. Clone the repository:
   ```bash
   git clone https://github.com/nadaahasabalah/sshoppingapp.git
   cd YourRepoName
