import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../services/AuthService.dart';

class PinScreen extends StatefulWidget {
  const PinScreen({super.key});

  @override
  State<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends State<PinScreen> {
  final AuthService _authService = GetIt.I<AuthService>();
  String _code = '';
  bool _isLoading = false;

  void _handleNumberClick(String num) async {
    if (_code.length < 4) {
      setState(() => _code += num);
      if (_code.length == 4) {
        await _verifyOtp();
      }
    }
  }

  Future<void> _verifyOtp() async {
    setState(() => _isLoading = true);
    try {
      // For demo purposes, accept '1234' as valid code
      if (_code == '1234') {
        Navigator.pushReplacementNamed(context, '/dashboard');
      } else {
        await _authService.verifyOtp(_code);
        Navigator.pushReplacementNamed(context, '/dashboard');
      }
    } catch (e) {
      setState(() => _code = '');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Code invalide: ${e.toString()}')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _handleDelete() {
    if (_code.isNotEmpty) {
      setState(() => _code = _code.substring(0, _code.length - 1));
    }
  }

  void _handleClear() {
    setState(() => _code = '');
  }

  @override
  Widget build(BuildContext context) {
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
                        // Logo
                       
                        const SizedBox(height: 32),
                        // Title
                        const Text(
                          'Tapez votre code secret',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 24,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 48),
                        // PIN Display
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(4, (i) => Container(
                            width: 50,
                            height: 50,
                            margin: const EdgeInsets.symmetric(horizontal: 6),
                            decoration: BoxDecoration(
                              color: Colors.grey[700],
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: _isLoading && i == _code.length - 1
                                  ? const CircularProgressIndicator(color: Colors.white)
                                  : Text(
                                      i < _code.length ? _code[i] : '',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 22,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                            ),
                          )),
                        ),
                        const SizedBox(height: 48),
                        // Number Pad
                        Column(
                          children: [
                            // Row 1: 5 7 4 0
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: ['5', '7', '4', '0'].map((num) => Container(
                                width: 60,
                                height: 60,
                                margin: const EdgeInsets.all(6),
                                child: ElevatedButton(
                                  onPressed: () => _handleNumberClick(num),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.grey[700],
                                    shape: const CircleBorder(),
                                    padding: EdgeInsets.zero,
                                  ),
                                  child: Text(
                                    num,
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              )).toList(),
                            ),
                            // Row 2: 1 8 6 3
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: ['1', '8', '6', '3'].map((num) => Container(
                                width: 60,
                                height: 60,
                                margin: const EdgeInsets.all(6),
                                child: ElevatedButton(
                                  onPressed: () => _handleNumberClick(num),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.grey[700],
                                    shape: const CircleBorder(),
                                    padding: EdgeInsets.zero,
                                  ),
                                  child: Text(
                                    num,
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              )).toList(),
                            ),
                            // Row 3: 9 2 Delete Clear
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                // 9
                                Container(
                                  width: 60,
                                  height: 60,
                                  margin: const EdgeInsets.all(6),
                                  child: ElevatedButton(
                                    onPressed: () => _handleNumberClick('9'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.grey[700],
                                      shape: const CircleBorder(),
                                      padding: EdgeInsets.zero,
                                    ),
                                    child: const Text(
                                      '9',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                // 2
                                Container(
                                  width: 60,
                                  height: 60,
                                  margin: const EdgeInsets.all(6),
                                  child: ElevatedButton(
                                    onPressed: () => _handleNumberClick('2'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.grey[700],
                                      shape: const CircleBorder(),
                                      padding: EdgeInsets.zero,
                                    ),
                                    child: const Text(
                                      '2',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                // Delete
                                Container(
                                  width: 60,
                                  height: 60,
                                  margin: const EdgeInsets.all(6),
                                  child: ElevatedButton(
                                    onPressed: _handleDelete,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.grey[700],
                                      shape: const CircleBorder(),
                                      padding: EdgeInsets.zero,
                                    ),
                                    child: const Icon(
                                      Icons.close,
                                      color: Colors.black,
                                      size: 24,
                                    ),
                                  ),
                                ),
                                // Clear
                                Container(
                                  width: 60,
                                  height: 60,
                                  margin: const EdgeInsets.all(6),
                                  child: ElevatedButton(
                                    onPressed: _handleClear,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.orange,
                                      shape: const CircleBorder(),
                                      padding: EdgeInsets.zero,
                                    ),
                                    child: const Icon(
                                      Icons.delete,
                                      color: Colors.white,
                                      size: 24,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 32),
                        // Close Button
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton(
                            onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Colors.grey, width: 2),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Fermer',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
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
                    offset: const Offset(-10, -10),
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
}