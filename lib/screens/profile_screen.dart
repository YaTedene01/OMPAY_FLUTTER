import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/intl.dart';
import '../services/AuthService.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final AuthService _authService = GetIt.I<AuthService>();
  bool _darkMode = true;
  bool _scannerEnabled = true;
  String _selectedLanguage = 'Français';

  Future<void> _logout() async {
    try {
      await _authService.logout();
      Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors de la déconnexion: ${e.toString()}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      body: SafeArea(
        child: Column(
          children: [
            // Status Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              color: Colors.grey[800],
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        DateFormat('HH:mm').format(DateTime.now()),
                        style: const TextStyle(color: Colors.white),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.favorite, color: Colors.white, size: 16),
                    ],
                  ),
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.signal_cellular_alt, color: Colors.white, size: 16),
                      const Icon(Icons.wifi, color: Colors.white, size: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                        color: Colors.white,
                        child: const Text(
                          '44',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      // Back Button
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton.icon(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.arrow_back, color: Colors.orange),
                          label: const Text(
                            'Retour',
                            style: TextStyle(color: Colors.orange, fontSize: 16),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // User Profile
                      Column(
                        children: [
                          Container(
                            width: 96,
                            height: 96,
                            decoration: BoxDecoration(
                              color: Colors.grey[700],
                              borderRadius: BorderRadius.circular(48),
                            ),
                            child: const Icon(
                              Icons.person,
                              color: Colors.grey,
                              size: 48,
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Ndeye Faye',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            '777571251',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 32),

                      // Divider
                      Container(
                        height: 1,
                        color: Colors.grey[700],
                        margin: const EdgeInsets.symmetric(vertical: 16),
                      ),

                      // Settings
                      Column(
                        children: [
                          // Dark Mode Toggle
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    const Text(
                                      '☀️',
                                      style: TextStyle(fontSize: 20),
                                    ),
                                    const SizedBox(width: 16),
                                    const Text(
                                      'Sombre',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                GestureDetector(
                                  onTap: () {
                                    setState(() => _darkMode = !_darkMode);
                                  },
                                  child: Container(
                                    width: 56,
                                    height: 28,
                                    decoration: BoxDecoration(
                                      color: _darkMode ? Colors.orange : Colors.grey[600],
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Align(
                                      alignment: _darkMode ? Alignment.centerRight : Alignment.centerLeft,
                                      child: Container(
                                        width: 24,
                                        height: 24,
                                        margin: const EdgeInsets.all(2),
                                        decoration: const BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Scanner Toggle
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.qr_code_scanner,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 16),
                                    const Text(
                                      'Scanner',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                GestureDetector(
                                  onTap: () {
                                    setState(() => _scannerEnabled = !_scannerEnabled);
                                  },
                                  child: Container(
                                    width: 56,
                                    height: 28,
                                    decoration: BoxDecoration(
                                      color: _scannerEnabled ? Colors.orange : Colors.grey[600],
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Align(
                                      alignment: _scannerEnabled ? Alignment.centerRight : Alignment.centerLeft,
                                      child: Container(
                                        width: 24,
                                        height: 24,
                                        margin: const EdgeInsets.all(2),
                                        decoration: const BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Language Selector
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.language,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 16),
                                    const Text(
                                      'Français',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                const Icon(
                                  Icons.chevron_right,
                                  color: Colors.grey,
                                  size: 20,
                                ),
                              ],
                            ),
                          ),

                          // Logout Button
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            child: InkWell(
                              onTap: _logout,
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.power_settings_new,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 16),
                                  const Text(
                                    'Se déconnecter',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 64),

                      // Version Info
                      const Text(
                        'OMPAY Version - 1.1.0(35)',
                        style: TextStyle(
                          color: Colors.orange,
                          fontSize: 14,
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
    );
  }
}