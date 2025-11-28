import 'package:flutter/material.dart';

class TransactionForm extends StatelessWidget {
  final String selectedAction;
  final TextEditingController recipientController;
  final TextEditingController amountController;
  final bool isLoading;
  final bool isDarkMode;
  final VoidCallback onValidate;

  const TransactionForm({
    super.key,
    required this.selectedAction,
    required this.recipientController,
    required this.amountController,
    required this.isLoading,
    required this.isDarkMode,
    required this.onValidate,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Input Fields
        Row(
          children: [
            Expanded(
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: SizedBox(
                      width: 200,
                      child: TextField(
                        controller: recipientController,
                        style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
                        decoration: InputDecoration(
                          hintText: selectedAction == 'payment' ? 'Saisir le code marchand' : 'Saisir le numéro/code m...',
                          hintStyle: TextStyle(color: isDarkMode ? Colors.grey[500] : Colors.grey[600]),
                          filled: true,
                          fillColor: isDarkMode ? Colors.grey[900] : Colors.grey[200],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6),
                            borderSide: BorderSide(color: isDarkMode ? Colors.white : Colors.black, width: 1),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6),
                            borderSide: BorderSide(color: isDarkMode ? Colors.white : Colors.black, width: 1),
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(6),
                              borderSide: const BorderSide(color: Colors.orange, width: 2),
                            ),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: SizedBox(
                      width: 200,
                      child: TextField(
                        controller: amountController,
                        style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
                        decoration: InputDecoration(
                          hintText: 'Saisir le montant',
                          hintStyle: TextStyle(color: isDarkMode ? Colors.grey[500] : Colors.grey[600]),
                          filled: true,
                          fillColor: isDarkMode ? Colors.grey[900] : Colors.grey[200],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6),
                            borderSide: BorderSide(color: isDarkMode ? Colors.white : Colors.black, width: 1),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6),
                            borderSide: BorderSide(color: isDarkMode ? Colors.white : Colors.black, width: 1),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6),
                            borderSide: const BorderSide(color: Colors.orange, width: 2),
                          ),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                        ),
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 30),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    // Scan QR code
                  },
                  child: Transform.translate(
                    offset: const Offset(10, -20),
                    child: Container(
                      width: 120,
                      height: 170,
                      child: Image.asset(
                        'assets/images/scanner.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),

        const SizedBox(height: 8),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: isLoading ? null : onValidate,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: isLoading
                ? const CircularProgressIndicator(color: Colors.white)
                : const Text(
                    'Valider',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
        ),
      ],
    );
  }
}