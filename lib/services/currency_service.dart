import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;
import '../models/currency.dart';
import '../models/exchange_rate.dart';
import '../data/currency_data.dart';

class CurrencyService {
  // Using a free API for currency exchange rates
  static const String _baseUrl = 'https://api.exchangerate-api.com/v4/latest';
  
  // Fetch the latest exchange rates
  Future<ExchangeRate> getLatestRates(String baseCurrency) async {
    try {
      final url = Uri.parse('$_baseUrl/$baseCurrency');
     
      
      final response = await http.get(url);
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final result = ExchangeRate.fromJson(data);
        return result;
      } else {
        throw Exception('Failed to load exchange rates: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load exchange rates: $e');
    }
  }

  // Get a list of all available currencies
  List<Currency> getCommonCurrencies() {
    // Use the comprehensive currency data from the separate file
    return CurrencyData.getAllCurrencies();
  }

  // Get a specific currency by code
  Currency? getCurrencyByCode(String code) {
    final currencies = getCommonCurrencies();
    try {
      return currencies.firstWhere((currency) => currency.code == code);
    } catch (e) {
      return null;
    }
  }
}
