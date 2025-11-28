import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/transaction.dart';

class TransactionDetailBottomSheet extends StatelessWidget {
  final Transaction transaction;

  const TransactionDetailBottomSheet({super.key, required this.transaction});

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

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle for dragging
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[600],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          // Arrows at top
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/flech1.png',
                width: 60,
                height: 60,
              ),
              const SizedBox(width: 10),
              Transform.translate(
                offset: const Offset(-10, -10),
                child: Image.asset(
                  'assets/images/flech2.png',
                  width: 45,
                  height: 45,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Type at top in green
          Text(
            _getTransactionTitle(transaction),
            style: const TextStyle(
              color: Colors.green,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          // Date and Amount
          _buildDetailRow('Date', DateFormat('dd/MM/yyyy HH:mm').format(transaction.createdAt)),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Montant',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
              ),
              Text(
                _formatTransactionAmount(transaction),
                style: TextStyle(
                  color: _getTransactionAmountColor(transaction),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          // Sender and Recipient
          _buildDetailRow('Expéditeur', 'Ndeye'), // Assuming current user
          const SizedBox(height: 20),
          _buildDetailRow('Destinataire', transaction.counterparty ?? 'Inconnu'),
          const SizedBox(height: 20),
          _buildDetailRow('Référence', transaction.id),
          const SizedBox(height: 20),
          // Close button
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
            ),
            child: const Text(
              'Fermer',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 16,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class TransactionHistory extends StatelessWidget {
  final List<Transaction> transactions;
  final bool isRefreshing;
  final VoidCallback onRefresh;
  final bool isDarkMode;

  const TransactionHistory({
    super.key,
    required this.transactions,
    required this.isRefreshing,
    required this.onRefresh,
    required this.isDarkMode,
  });

  void _showTransactionDetail(BuildContext context, Transaction transaction) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      builder: (context) => TransactionDetailBottomSheet(transaction: transaction),
    );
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
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Historique',
                style: TextStyle(
                  color: isDarkMode ? Colors.white : Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: isRefreshing ? null : onRefresh,
                icon: isRefreshing
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(color: Colors.orange, strokeWidth: 2),
                      )
                    : const Icon(Icons.refresh, color: Colors.orange),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                final transaction = transactions[index];
                return GestureDetector(
                  onTap: () => _showTransactionDetail(context, transaction),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isDarkMode ? Colors.grey[800] : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: isDarkMode ? null : [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          spreadRadius: 1,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: isDarkMode ? Colors.grey[700] : Colors.grey[300],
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
                          children: [
                            Text(
                              _getTransactionTitle(transaction),
                              style: TextStyle(
                                color: isDarkMode ? Colors.white : Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              _getTransactionSubtitle(transaction),
                              style: TextStyle(
                                color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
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
                              color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
              },
            ),
          ),
        ],
      ),
    );
  }
}