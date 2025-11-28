import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/api_service.dart';
import '../models/api/api_models.dart';
import '../models/transaction.dart';

class CompteService {
  final ApiService _apiService;

  CompteService(this._apiService);

  Future<DashboardResponse> getDashboard() async {
    final response = await _apiService.getDashboard();
    return DashboardResponse.fromJson(response['data']);
  }

  Future<TransferResponse> transfer({
    String? toPhone,
    String? toCompteId,
    required double montant,
  }) async {
    final request = TransferRequest(
      montant: montant,
      toPhone: toPhone,
      toCompteId: toCompteId,
    );
    final response = await _apiService.transfer(request);
    return TransferResponse.fromJson(response);
  }

  Future<PaymentResponse> paiement(String codeMarchand, double montant) async {
    final request = PaymentRequest(
      codeMarchand: codeMarchand,
      montant: montant,
    );
    final response = await _apiService.payWithCode(request);
    return PaymentResponse.fromJson(response);
  }

  Future<TransactionListResponse> getTransactions({int perPage = 15, String? type}) async {
    try {
      final response = await _apiService.getTransactions(perPage: perPage, type: type);
      final transactionResponse = TransactionListResponse.fromJson(response);
      // Cache the transactions locally
      await _saveTransactions(transactionResponse.data);
      return transactionResponse;
    } catch (e) {
      // On error, return cached transactions
      final cachedTransactions = await _loadCachedTransactions();
      return TransactionListResponse(data: cachedTransactions, currentPage: 1, perPage: perPage, total: cachedTransactions.length);
    }
  }

  Future<SoldeResponse> getSolde() async {
    try {
      final response = await _apiService.getSolde();
      final soldeResponse = SoldeResponse.fromJson(response);
      // Cache the solde locally
      await _saveSolde(soldeResponse.solde);
      return soldeResponse;
    } catch (e) {
      // On error, return cached solde if available
      final cachedSolde = await _loadCachedSolde();
      if (cachedSolde != null) {
        return SoldeResponse(
          compteId: '',
          solde: cachedSolde,
          devise: 'XOF',
          dernierMaj: DateTime.now(),
        );
      }
      rethrow;
    }
  }

  Future<String> getUserInfoByAccountId(String accountId) async {
    try {
      return accountId;
    } catch (e) {
      return 'Utilisateur inconnu';
    }
  }

  Future<void> _saveTransactions(List<Transaction> transactions) async {
    final prefs = await SharedPreferences.getInstance();
    final transactionsJson = transactions.map((t) => t.toJson()).toList();
    await prefs.setString('cached_transactions', jsonEncode(transactionsJson));
  }

  Future<List<Transaction>> _loadCachedTransactions() async {
    final prefs = await SharedPreferences.getInstance();
    final transactionsString = prefs.getString('cached_transactions');
    if (transactionsString != null) {
      final transactionsJson = jsonDecode(transactionsString) as List;
      return transactionsJson.map((json) => Transaction.fromJson(json)).toList();
    }
    return [];
  }

  Future<void> clearCachedTransactions() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('cached_transactions');
  }

  Future<void> _saveSolde(double solde) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('cached_solde', solde);
  }

  Future<double?> _loadCachedSolde() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble('cached_solde');
  }

  Future<void> clearCachedSolde() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('cached_solde');
  }

  Future<void> updateCachedSolde(double solde) async {
    await _saveSolde(solde);
  }

}
