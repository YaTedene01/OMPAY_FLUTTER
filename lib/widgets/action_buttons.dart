import 'package:flutter/material.dart';

class ActionButtons extends StatelessWidget {
  final String selectedAction;
  final ValueChanged<String> onActionSelected;
  final bool isDarkMode;

  const ActionButtons({
    super.key,
    required this.selectedAction,
    required this.onActionSelected,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => onActionSelected('payment'),
          child: Row(
            children: [
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: selectedAction == 'payment' ? Colors.orange : (isDarkMode ? Colors.white : Colors.black), width: 2),
                  color: selectedAction == 'payment' ? Colors.orange : Colors.transparent,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Payer',
                style: TextStyle(
                  color: selectedAction == 'payment' ? Colors.orange : (isDarkMode ? Colors.white : Colors.black),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 32),
        GestureDetector(
          onTap: () => onActionSelected('transfer'),
          child: Row(
            children: [
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: selectedAction == 'transfer' ? Colors.orange : (isDarkMode ? Colors.white : Colors.black), width: 2),
                  color: selectedAction == 'transfer' ? Colors.orange : Colors.transparent,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Transférer',
                style: TextStyle(
                  color: selectedAction == 'transfer' ? Colors.orange : (isDarkMode ? Colors.white : Colors.black),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}