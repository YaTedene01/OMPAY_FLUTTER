import 'package:flutter/material.dart';

class DrawerMenu extends StatelessWidget {
  final bool isDarkMode;
  final bool isScannerEnabled;
  final String language;
  final ValueChanged<bool> onDarkModeChanged;
  final ValueChanged<bool> onScannerChanged;
  final VoidCallback onLanguageChanged;
  final VoidCallback onLogout;

  const DrawerMenu({
    super.key,
    required this.isDarkMode,
    required this.isScannerEnabled,
    required this.language,
    required this.onDarkModeChanged,
    required this.onScannerChanged,
    required this.onLanguageChanged,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.grey[900],
      child: SafeArea(
        child: Column(
          children: [
            // Profile Section
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: isDarkMode ? Colors.white : Colors.grey[300],
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.person, size: 40, color: isDarkMode ? Colors.grey[400] : Colors.grey[600]),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Ndeye Faye',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    '777571251',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ),
            // Separator
            Container(
              margin: const EdgeInsets.symmetric(vertical: 32),
              height: 1,
              color: isDarkMode ? Colors.grey[500] : Colors.grey[300],
            ),
            // Menu Options
            Expanded(
              child: Column(
                children: [
                  // Sombre Toggle
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.wb_sunny, color: Colors.white, size: 24),
                            const SizedBox(width: 12),
                            const Text(
                              'Sombre',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        Switch(
                          value: isDarkMode,
                          onChanged: onDarkModeChanged,
                          activeColor: Colors.orange,
                        ),
                      ],
                    ),
                  ),
                  // Scanner Toggle
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.qr_code_scanner, color: Colors.white, size: 24),
                            const SizedBox(width: 12),
                            const Text(
                              'Scanner',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        Switch(
                          value: isScannerEnabled,
                          onChanged: onScannerChanged,
                          activeColor: Colors.orange,
                        ),
                      ],
                    ),
                  ),
                  // Language
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.language, color: Colors.white, size: 24),
                            const SizedBox(width: 12),
                            const Text(
                              'Langue',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        DropdownButton<String>(
                          value: language,
                          dropdownColor: Colors.grey[800],
                          style: const TextStyle(color: Colors.white),
                          underline: Container(),
                          items: const [
                            DropdownMenuItem(
                              value: 'Français',
                              child: Text('Français'),
                            ),
                            DropdownMenuItem(
                              value: 'English',
                              child: Text('English'),
                            ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              onLanguageChanged();
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  // Logout
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    child: GestureDetector(
                      onTap: onLogout,
                      child: Row(
                        children: [
                          Icon(Icons.power_settings_new, color: isDarkMode ? Colors.white : Colors.black, size: 24),
                          const SizedBox(width: 12),
                          const Text(
                            'Se déconnecter',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Version
            Padding(
              padding: const EdgeInsets.all(16),
              child: const Text(
                'OMPAY Version - 1.1.0(35)',
                style: TextStyle(
                  color: Colors.orange,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}