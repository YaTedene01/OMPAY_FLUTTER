import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/intl.dart';
import '../models/transaction.dart';
import '../services/CompteService.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  final CompteService _compteService = GetIt.I<CompteService>();
  List<Transaction> _transactions = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTransactions();
  }

  Future<void> _loadTransactions() async {
    try {
      final response = await _compteService.getTransactions(perPage: 50);
      setState(() {
        _transactions = response.data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors du chargement: ${e.toString()}')),
      );
    }
  }

  String _formatTransactionAmount(Transaction transaction) {
    final formatter = NumberFormat('#,###', 'fr_FR');
    final amount = '${formatter.format(transaction.montant.abs())} CFA';

    if (transaction.type == 'credit' || transaction.type == 'transfer_received') {
      return '+ $amount';
    } else {
      return '- $amount';
    }
  }

  Color _getTransactionAmountColor(Transaction transaction) {
    if (transaction.type == 'credit' || transaction.type == 'transfer_received') {
      return Colors.green;
    } else {
      return Colors.red;
    }
  }

  String _getTransactionTitle(Transaction transaction) {
    switch (transaction.type) {
      case 'credit':
        return 'Achat crédit';
      case 'debit':
        return 'Paiement';
      case 'transfer_sent':
        return 'Transfert d\'argent';
      case 'transfer_received':
        return 'Transfert reçu';
      default:
        return transaction.type;
    }
  }

  String _getTransactionSubtitle(Transaction transaction) {
    if (transaction.counterparty != null) {
      return transaction.counterparty!;
    }
    return 'Transaction';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1c1b21),
      appBar: AppBar(
        title: const Text('Transactions', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.grey[900],
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _transactions.isEmpty
              ? const Center(
                  child: Text(
                    'Aucune transaction trouvée',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: _transactions.length,
                  itemBuilder: (context, index) {
                    final transaction = _transactions[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[800],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.grey[700],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              transaction.type == 'credit' || transaction.type == 'transfer_received'
                                  ? Icons.credit_card
                                  : Icons.send,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _getTransactionTitle(transaction),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  _getTransactionSubtitle(transaction),
                                  style: TextStyle(
                                    color: Colors.grey[400],
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                _formatTransactionAmount(transaction),
                                style: TextStyle(
                                  color: _getTransactionAmountColor(transaction),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                DateFormat('dd/MM HH:mm').format(transaction.createdAt),
                                style: TextStyle(
                                  color: Colors.grey[400],
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
    );
  }
}