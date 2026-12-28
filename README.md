# Expense Tracker App 💰

A simple and user-friendly Expense Tracker application built with **Flutter**. This app helps users manage their daily income and expenses, organize transactions by category, monitor monthly budgets, and understand their spending habits.

## 📱 Screenshots


### home page
![home](screenshot/home%20.png)

### transaction
![transaction](screenshot/transaction.png)

### statistics 

![statistics](screenshot/transaction.png)

### budget

![statistics](screenshot/budget.png.png)

### profile

![statistics](screenshot/profile.png.png)


### add expense

![statistics](screenshot/addexpense.png)


### update/edit ecxpense

![statistics](screenshot/update.png)

| Home | Transactions | Statistics |
|---|---|---|
| Add screenshot | Add screenshot | Add screenshot |

| Budget | Profile |
|---|---|
| Add screenshot | Add screenshot |

## ✨ Features

- **Dashboard:** View total balance, income, and expenses.
- **Transaction Management:** Add, edit, delete, and view transactions.
- **Categories:** Organize income and expenses by category.
- **Budget Management:** Create and monitor monthly budgets.
- **Search:** Search transactions by title.

- **Statistics:** View spending information through charts and reports.
- **Profile:** View and manage user profile information.
- **Local Storage:** Store transaction data locally using Drift database.

## 🛠️ Technologies Used

- Flutter
- Dart
- Riverpod – State management
- Drift – Local database
- SQLite – Database storage
- Material Design

## 🏗️ Project Architecture

The application follows a layered architecture to separate database operations, business logic, state management, and UI.

```text
lib/
│
├── core/
│   ├── database/
│   ├── providers/
│   └── widgets/
│
├── features/
│   ├── transactions/
│   │   ├── data/
│   │   │   ├── tables/
│   │   │   ├── dao/
│   │   │   ├── local_ds/
│   │   │   └── repositories/
│   │   ├── providers/
│   │   └── presentation/
│   │
│   ├── categories/
│   ├── budgets/
│   ├── statistics/
│   └── profile/
│
└── main.dart
```

## 📦 Dependencies

Main packages used in this project:

- `flutter_riverpod`
- `drift`
- `drift_flutter`
- `path_provider`

Additional dependencies may be used for charts, icons, and other features.

## 🚀 Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/expense_tracker.git
```

### 2. Navigate to the project directory

```bash
cd expense_tracker
```

### 3. Install dependencies

```bash
flutter pub get
```

### 4. Generate Drift database files

```bash
dart run build_runner build --delete-conflicting-outputs
```

### 5. Run the application

```bash
flutter run
```

## 🎯 Project Goals

This project is developed as a practical Flutter application to demonstrate:

- Flutter UI development
- Dart programming fundamentals
- State management with Riverpod
- Local database operations using Drift
- CRUD operations
- Application architecture
- Search, filtering, and sorting
- Form validation and user interaction

## 📚 Learning Outcomes

Building this application helps strengthen practical knowledge of Flutter development, database integration, state management, and real-world application development.

## 👨‍💻 Developer

**BJC Flutter Developer**

GitHub:https://github.com/bjcflutterdev/expense_tracker_app

---

⭐ If you find this project useful, feel free to star the repository!