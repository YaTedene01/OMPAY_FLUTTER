import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'api_service.dart';
import '../services/AuthService.dart';
import '../services/CompteService.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {
  // await dotenv.load(fileName: '.env');

  // final baseUrl = dotenv.env['API_BASE_URL'] ?? 'https://ompay-wex1.onrender.com';
  final baseUrl = 'https://ompay-wex1.onrender.com';

  getIt.registerSingleton<ApiService>(ApiService(baseUrl: baseUrl));

  getIt.registerSingleton<AuthService>(AuthService(getIt<ApiService>()));
  getIt.registerSingleton<CompteService>(CompteService(getIt<ApiService>()));
}