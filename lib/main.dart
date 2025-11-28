import 'package:flutter/material.dart';
import 'core/injection_dependance.dart';
import 'screens/logo_screen.dart';
import 'screens/login_screen.dart';
import 'screens/pin_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/transfer_screen.dart';
import 'screens/payment_screen.dart';
import 'screens/transactions_screen.dart';
import 'screens/solde_screen.dart';
import 'screens/transaction_detail_screen.dart';
import 'screens/maxit_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OMPAY Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const LogoScreen(),
        '/login': (context) => LoginScreen(),
        '/pin': (context) => PinScreen(),
        '/dashboard': (context) => DashboardScreen(),
        '/profile': (context) => ProfileScreen(),
        '/transfer': (context) => TransferScreen(),
        '/payment': (context) => PaymentScreen(),
        '/transactions': (context) => TransactionsScreen(),
        '/solde': (context) => SoldeScreen(),
        '/transaction_detail': (context) => const TransactionDetailScreen(),
        '/maxit': (context) => const MaxitScreen(),
      },
    );
  }
}

