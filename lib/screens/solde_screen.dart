import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/intl.dart';
import '../models/compte.dart';
import '../services/CompteService.dart';

class SoldeScreen extends StatefulWidget {
  const SoldeScreen({super.key});

  @override
  State<SoldeScreen> createState() => _SoldeScreenState();
}

class _SoldeScreenState extends State<SoldeScreen> {
  final CompteService _compteService = GetIt.I<CompteService>();
  Compte? _compte;
  bool _showBalance = false;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final dashboardResponse = await _compteService.getDashboard();
      setState(() {
        _compte = dashboardResponse.compte;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors du chargement: ${e.toString()}')),
      );
    }
  }

  String _formatBalance(double balance) {
    final formatter = NumberFormat('#,###', 'fr_FR');
    return formatter.format(balance);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1c1b21),
      appBar: AppBar(
        title: const Text('Solde', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.grey[900],
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 48),
                  const Text(
                    'Votre Solde',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Container(
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      color: Colors.grey[800],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        _showBalance && _compte != null
                            ? RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: _formatBalance(_compte!.solde),
                                      style: const TextStyle(
                                        color: Colors.orange,
                                        fontSize: 48,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const TextSpan(
                                      text: ' FCFA',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : RichText(
                                text: const TextSpan(
                                  children: [
                                    TextSpan(
                                      text: '******',
                                      style: TextStyle(
                                        color: Colors.orange,
                                        fontSize: 48,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    TextSpan(
                                      text: ' FCFA',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                        const SizedBox(height: 16),
                        IconButton(
                          onPressed: () {
                            setState(() => _showBalance = !_showBalance);
                          },
                          icon: Icon(
                            _showBalance ? Icons.visibility_off : Icons.visibility,
                            color: Colors.white,
                            size: 32,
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
}