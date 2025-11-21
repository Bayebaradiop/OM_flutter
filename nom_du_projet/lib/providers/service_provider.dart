import 'package:flutter/material.dart';
import '../api_service/api_service.dart';
import '../services/auth_service.dart';
import '../services/compte_service.dart';
import '../services/transaction_service.dart';
import '../services/PaiementMarchandService.dart';

// Provider pour ApiService
class ApiServiceProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  ApiService get apiService => _apiService;
  
  Future<void> loadToken() async {
    await _apiService.loadToken();
    notifyListeners();
  }
}

// Provider pour AuthService
class AuthServiceProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  
  AuthService get authService => _authService;
}

// Provider pour CompteService
class CompteServiceProvider extends ChangeNotifier {
  final CompteService _compteService = CompteService();
  
  CompteService get compteService => _compteService;
}

// Provider pour TransactionService
class TransactionServiceProvider extends ChangeNotifier {
  final TransactionService _transactionService = TransactionService();
  
  TransactionService get transactionService => _transactionService;
}

// Provider pour PaiementMarchandService
class PaiementServiceProvider extends ChangeNotifier {
  final PaiementMarchandService _paiementService = PaiementMarchandService();
  
  PaiementMarchandService get paiementService => _paiementService;
}