import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/transaction.dart';

class TransactionDetailScreen extends StatelessWidget {
  const TransactionDetailScreen({super.key});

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
    final transaction = ModalRoute.of(context)!.settings.arguments as Transaction;

    return Scaffold(
      backgroundColor: Colors.grey[900],
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // Back Arrow
                  Align(
                    alignment: Alignment.topLeft,
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 400),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Transaction Icon
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                color: Colors.grey[700],
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                transaction.type == 'credit' || transaction.type == 'transfer_received'
                                    ? Icons.credit_card
                                    : Icons.send,
                                color: Colors.white,
                                size: 40,
                              ),
                            ),
                            const SizedBox(height: 24),
                            // Transaction Title
                            Text(
                              _getTransactionTitle(transaction),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 16),
                            // Amount
                            Text(
                              _formatTransactionAmount(transaction),
                              style: TextStyle(
                                color: _getTransactionAmountColor(transaction),
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 32),
                            // Details
                            Container(
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                color: Colors.grey[800],
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                children: [
                                  _buildDetailRow('Date', DateFormat('dd/MM/yyyy HH:mm').format(transaction.createdAt)),
                                  const SizedBox(height: 16),
                                  _buildDetailRow('Type', transaction.type),
                                  if (transaction.counterparty != null) ...[
                                    const SizedBox(height: 16),
                                    _buildDetailRow('Contrepartie', transaction.counterparty!),
                                  ],
                                  const SizedBox(height: 16),
                                  _buildDetailRow('Montant', '${transaction.montant} CFA'),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Arrows
            Positioned(
              top: 60,
              left: 20,
              right: 20,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/flech1.png',
                    width: 60,
                    height: 60,
                  ),
                  const SizedBox(width: 5),
                  Transform.translate(
                    offset: const Offset(-8, -10),
                    child: Image.asset(
                      'assets/images/flech2.png',
                      width: 40,
                      height: 40,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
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