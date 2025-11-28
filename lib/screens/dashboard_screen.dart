import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../models/compte.dart';
import '../models/transaction.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/action_buttons.dart';
import '../widgets/transaction_form.dart';
import '../widgets/transaction_history.dart';
import '../widgets/drawer_menu.dart';
import '../core/theme_provider.dart';
import '../services/AuthService.dart';
import '../services/CompteService.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final CompteService _compteService = GetIt.I<CompteService>();
  final AuthService _authService = GetIt.I<AuthService>();
  Compte? _compte;
  List<Transaction> _transactions = [];
  bool _showBalance = false;
  bool _isLoading = true;
  bool _isDarkMode = true;
  bool _isScannerEnabled = true;
  String _language = 'Français';
  String _selectedAction = 'payment'; // 'payment' or 'transfer'
  bool _isTransactionLoading = false;
  bool _isRefreshing = false;

  final TextEditingController _recipientController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  void dispose() {
    _recipientController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    setState(() => _isRefreshing = true);
    try {
      final soldeResponse = await _compteService.getSolde();
      final transactionsResponse = await _compteService.getTransactions(perPage: 10);

      setState(() {
        // Create a Compte object with the solde
        _compte = Compte(solde: soldeResponse.solde, id: soldeResponse.compteId, userId: 0, devise: soldeResponse.devise, createdAt: DateTime.now(), updatedAt: soldeResponse.dernierMaj);
        _transactions = transactionsResponse.data;
        _isLoading = false;
        _isRefreshing = false;
      });
    } catch (e) {
      setState(() {
        // On error, set default balance
        _compte = Compte(solde: 1250000.0, id: '', userId: 0, devise: 'XOF', createdAt: DateTime.now(), updatedAt: DateTime.now());
        _isLoading = false;
        _isRefreshing = false;
      });
      // Don't show error for demo
    }
  }


  Future<void> _makeTransaction() async {
    if (_recipientController.text.isEmpty || _amountController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez remplir tous les champs')),
      );
      return;
    }

    final montant = double.tryParse(_amountController.text);
    if (montant == null || montant <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Montant invalide')),
      );
      return;
    }

    setState(() => _isTransactionLoading = true);
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));
      // Uncomment for real API:
      // if (_selectedAction == 'payment') {
      //   await _compteService.paiement(_recipientController.text, montant);
      // } else {
      //   await _compteService.transfer(toPhone: _recipientController.text, montant: montant);
      // }

      // Simulate balance update
      if (_compte != null) {
        final newSolde = _compte!.solde - montant;
        _compte = Compte(
          id: _compte!.id,
          userId: _compte!.userId,
          solde: newSolde,
          devise: _compte!.devise,
          createdAt: _compte!.createdAt,
          updatedAt: DateTime.now(),
        );
        // Update cached solde
        await _compteService.updateCachedSolde(newSolde);
      }

      // Simulate adding transaction
      final newTransaction = Transaction(
        id: '',
        compteId: '',
        type: _selectedAction == 'payment' ? 'debit' : 'transfer_sent',
        montant: montant,
        status: 'completed',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        counterparty: _recipientController.text,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_selectedAction == 'payment' ? 'Paiement effectué avec succès' : 'Transfert effectué avec succès')),
      );
      _recipientController.clear();
      _amountController.clear();
      // Reload transactions (simulate)
      // final transactionsResponse = await _compteService.getTransactions(perPage: 10);
      setState(() {
        _transactions = [newTransaction, ..._transactions];
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur: ${e.toString()}')),
      );
    } finally {
      setState(() => _isTransactionLoading = false);
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _isDarkMode ? const Color(0xFF1c1b21) : Colors.grey[50],
      drawer: DrawerMenu(
        isDarkMode: _isDarkMode,
        isScannerEnabled: _isScannerEnabled,
        language: _language,
        onDarkModeChanged: (value) {
          setState(() => _isDarkMode = value);
        },
        onScannerChanged: (value) {
          setState(() => _isScannerEnabled = value);
        },
        onLanguageChanged: () {
          setState(() {
            _language = _language == 'Français' ? 'English' : 'Français';
          });
        },
        onLogout: () async {
          try {
            await _authService.logout();
          } catch (e) {
            // Handle error if needed
          }
          Navigator.pushReplacementNamed(context, '/login');
        },
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Builder(
              builder: (context) => SafeArea(
                child: Column(
                  children: [
                    // Header
                    DashboardHeader(
                      showBalance: _showBalance,
                      balance: _compte?.solde,
                      onToggleBalance: () {
                        setState(() => _showBalance = !_showBalance);
                      },
                      isDarkMode: _isDarkMode,
                    ),

                    // Main Actions
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 16),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        margin: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: _isDarkMode ? const Color(0xFF1c1b20) : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: _isDarkMode ? Colors.white.withOpacity(0.3) : Colors.black.withOpacity(0.2),
                              blurRadius: 25,
                              spreadRadius: 3,
                              offset: const Offset(0, 0),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            // Action Buttons
                            ActionButtons(
                              selectedAction: _selectedAction,
                              onActionSelected: (action) {
                                setState(() => _selectedAction = action);
                              },
                              isDarkMode: _isDarkMode,
                            ),

                            const SizedBox(height: 12),

                            // Transaction Form
                            TransactionForm(
                              selectedAction: _selectedAction,
                              recipientController: _recipientController,
                              amountController: _amountController,
                              isLoading: _isTransactionLoading,
                              isDarkMode: _isDarkMode,
                              onValidate: _makeTransaction,
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Max it Access
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Pour toute autre opération',
                              style: TextStyle(color: _isDarkMode ? Colors.white : Colors.black, fontSize: 14,fontWeight: FontWeight.bold),
                            ),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pushNamed(context, '/maxit');
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF424242),
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: Colors.orange,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: 'Max ',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        TextSpan(
                                          text: 'it',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  'Accéder à Max it',
                                  style: TextStyle(
                                    color: _isDarkMode ? Colors.white : Colors.black,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Transaction History - Scrollable
                    Expanded(
                      child: TransactionHistory(
                        transactions: _transactions,
                        isRefreshing: _isRefreshing,
                        onRefresh: _loadData,
                        isDarkMode: _isDarkMode,
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}