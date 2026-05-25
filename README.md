# Flutter Financial Tracker

A comprehensive financial tracking application built with Flutter. This app helps you manage your income, expenses, budgets, and analyze your spending patterns.

## Features

### 📊 Dashboard
- Display total balance with income and expense breakdown
- Quick action buttons for easy navigation
- Recent transactions overview
- Real-time balance updates

### 💰 Transaction Management
- Add, edit, and delete transactions
- Support for both income and expense transactions
- Multiple expense categories (Food & Dining, Transportation, Entertainment, etc.)
- Multiple income categories (Salary, Freelance, Investment, etc.)
- Transaction details (date, category, payment method, description)
- Swipe-to-delete functionality

### 📈 Budget Tracking
- Create and manage budgets by category
- Visual progress indicators
- Budget limit alerts when exceeded
- Monthly budget reset

### 📉 Analytics & Reports
- Category-wise expense analysis with pie charts
- Monthly income vs expense comparison with bar charts
- Summary statistics (total income, expense, balance)
- Visual data representation

### ⚙️ Settings
- Notification preferences
- Dark mode toggle
- Currency selection
- Data export options (coming soon)
- App information

## Tech Stack

- **Frontend**: Flutter 3.0+
- **State Management**: Provider
- **Database**: SQLite with sqflite
- **Charts**: FL Chart and Syncfusion Charts
- **UI**: Material Design 3
- **Font**: Google Fonts (Poppins)

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   ├── transaction.dart     # Transaction model
│   └── budget.dart          # Budget model
├── providers/
│   ├── transaction_provider.dart  # Transaction state management
│   └── budget_provider.dart       # Budget state management
├── screens/
│   ├── home_screen.dart     # Dashboard
│   ├── transactions_screen.dart
│   ├── budgets_screen.dart
│   ├── analytics_screen.dart
│   └── settings_screen.dart
├── services/
│   └── database_service.dart # SQLite operations
└── widgets/
    ├── balance_card.dart
    ├── transaction_list.dart
    ├── add_transaction_dialog.dart
    └── add_budget_dialog.dart
```

## Installation

1. Clone the repository:
```bash
git clone https://github.com/rachanastha260/flutter-financial-tracker.git
cd flutter-financial-tracker
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## Usage

### Adding a Transaction
1. Tap the floating action button on the Transactions screen
2. Select transaction type (Income/Expense)
3. Enter title and amount
4. Choose category and payment method
5. Optionally add description
6. Save the transaction

### Creating a Budget
1. Go to the Budget tab
2. Tap the floating action button
3. Select a category
4. Enter your budget limit
5. Create the budget

### Viewing Analytics
1. Navigate to the Analytics tab
2. Switch between Category and Monthly views
3. View pie charts for expense breakdown
4. View bar charts for monthly trends
5. Check summary statistics

## Database

The app uses SQLite for local data persistence. All transactions and budgets are stored locally on the device.

### Tables

**transactions**
- id (PRIMARY KEY)
- title
- amount
- date
- category
- type
- description
- paymentMethod

**budgets**
- id (PRIMARY KEY)
- category
- limit
- createdDate
- resetDate

## Future Enhancements

- [ ] Cloud backup and sync
- [ ] Multiple currency support
- [ ] Recurring transactions
- [ ] Custom categories
- [ ] Goal tracking
- [ ] Biometric authentication
- [ ] PDF report generation
- [ ] CSV data export
- [ ] Push notifications
- [ ] Dark theme improvements

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

MIT License - See LICENSE file for details

## Support

For support, email support@financialtracker.com or open an issue on GitHub.

## Author

**Rachana Stha**
- GitHub: [@rachanastha260](https://github.com/rachanastha260)

---

**Last Updated**: May 2024
