# 🛍️ ShopWave

A full-stack Flutter E-Commerce application with a modern UI, secure authentication, product management, shopping cart, payment integration, and an Admin Panel.

## 📱 App Preview

<p align="center">
  <img src="screenshots/auth_screen.png" alt="ShopWave Authentication Screen" width="300"/>
</p>

---

# ✨ Features

### User

- Email & Password Authentication
- Persistent Login
- Browse Products
- Search Products
- Browse by Categories
- Product Details
- Product Ratings
- Deal of the Day
- Shopping Cart
- Google Pay / Apple Pay Integration
- Place Orders
- View My Orders
- Order Details
- User Profile
- Sign Out

### Admin

- Admin Dashboard
- Add Products
- View Products
- Delete Products
- Manage Orders
- Update Order Status
- View Total Earnings
- Category-wise Sales Analytics

---

# 🚀 Running Locally

After cloning the repository:

```bash
git clone https://github.com/Obaidkorai-678/shopwave.git
cd shopwave
```

## Backend Setup

### 1. Create a MongoDB Atlas Cluster

- Create a MongoDB Atlas project and cluster.
- Obtain your MongoDB connection string.
- Replace the MongoDB URI in:

```
server/index.js
```

### 2. Configure Backend

```bash
cd server
npm install
npm run dev
```

or

```bash
npm start
```

---

## Cloudinary Setup

- Create a Cloudinary account.
- Enable **Unsigned Uploads**.
- Copy your **Cloud Name** and **Upload Preset**.
- Replace them in:

```
lib/features/admin/services/admin_services.dart
```

---

## Flutter Setup

Replace your backend API URL in:

```
lib/constants/global_variables.dart
```

with your local IP address.

Then run:

```bash
flutter pub get
flutter run
```

---

# 🛠 Tech Stack

### Frontend

- Flutter
- Dart
- Provider
- HTTP

### Backend

- Node.js
- Express.js
- MongoDB
- Mongoose
- JWT Authentication
- Cloudinary

---

# 📂 Project Structure

```
lib/
├── common/
├── constants/
├── features/
├── models/
├── providers/
├── router.dart
└── main.dart
```

---

# 👨‍💻 Author

**Obaid Korai**

GitHub: https://github.com/Obaidkorai-678

---

# 📄 License

This project is licensed under the MIT License.