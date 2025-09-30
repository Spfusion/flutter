import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/currency.dart';
import '../models/exchange_rate.dart';
import 'currency_service.dart';

class CurrencyProvider extends ChangeNotifier {
  final CurrencyService _currencyService = CurrencyService();
  
  // Default currencies
  Currency _fromCurrency = Currency(code: 'USD', name: 'US Dollar', symbol: '\$', flag: '🇺🇸');
  Currency _toCurrency = Currency(code: 'EUR', name: 'Euro', symbol: '€', flag: '🇪🇺');
  
  // Default amount
  double _amount = 1.0;
  
  // Exchange rate data
  ExchangeRate? _exchangeRate;
  
  // Loading state
  bool _isLoading = false;
  
  // Error state
  String? _error;
  
  // History of conversions
  List<Map<String, dynamic>> _conversionHistory = [];
  
  // Getters
  Currency get fromCurrency => _fromCurrency;
  Currency get toCurrency => _toCurrency;
  double get amount => _amount;
  ExchangeRate? get exchangeRate => _exchangeRate;
  bool get isLoading => _isLoading;
  String? get error => _error;
  List<Map<String, dynamic>> get conversionHistory => _conversionHistory;
  List<Currency> get availableCurrencies => _currencyService.getCommonCurrencies();
  
  // Conversion result
  double get convertedAmount {
    if (_exchangeRate == null) return 0.0;
    return _exchangeRate!.convert(_amount, _fromCurrency.code, _toCurrency.code);
  }
  
  // Initialize provider
  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      // Initialization log removed for production UX.
      // Load saved preferences
      await _loadPreferences();
      
      
      // Fetch latest rates
      await fetchLatestRates();
      
      
      // Load conversion history
      await _loadConversionHistory();
      
      
      _error = null;
    } catch (e) {
      _error = e.toString();
    
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  // Set amount
  void setAmount(double amount) {
    _amount = amount;
    notifyListeners();
  }
  
  // Set from currency
  Future<void> setFromCurrency(Currency currency) async {
    _fromCurrency = currency;
    await _savePreferences();
    await fetchLatestRates();
    notifyListeners();
  }
  
  // Set to currency
  Future<void> setToCurrency(Currency currency) async {
    _toCurrency = currency;
    await _savePreferences();
    notifyListeners();
  }
  
  // Swap currencies
  Future<void> swapCurrencies() async {
    final temp = _fromCurrency;
    _fromCurrency = _toCurrency;
    _toCurrency = temp;
    await _savePreferences();
    await fetchLatestRates();
    notifyListeners();
  }
  
  // Fetch latest rates
  Future<void> fetchLatestRates() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      _exchangeRate = await _currencyService.getLatestRates(_fromCurrency.code);
      if (_exchangeRate != null) {
        _error = null;
      } else {
        _error = 'Failed to fetch exchange rates';
      }
    } catch (e) {
      _error = e.toString();

    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  // Save conversion to history
  Future<void> saveConversion() async {
    if (_exchangeRate == null) return;
    
    final conversion = {
      'fromCurrency': _fromCurrency.code,
      'toCurrency': _toCurrency.code,
      'amount': _amount,
      'convertedAmount': convertedAmount,
      'rate': _exchangeRate!.rates[_toCurrency.code] ?? 0.0,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    };
    
    _conversionHistory.insert(0, conversion);
    
    // Limit history to 10 items
    if (_conversionHistory.length > 10) {
      _conversionHistory = _conversionHistory.sublist(0, 10);
    }
    
    await _saveConversionHistory();
    notifyListeners();
  }
  
  // Clear history
  Future<void> clearHistory() async {
    _conversionHistory.clear();
    await _saveConversionHistory();
    notifyListeners();
  }
  
  // Load preferences
  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    
    final fromCurrencyCode = prefs.getString('fromCurrency') ?? 'USD';
    final toCurrencyCode = prefs.getString('toCurrency') ?? 'EUR';
    
    final fromCurrency = _currencyService.getCurrencyByCode(fromCurrencyCode);
    final toCurrency = _currencyService.getCurrencyByCode(toCurrencyCode);
    
    if (fromCurrency != null) _fromCurrency = fromCurrency;
    if (toCurrency != null) _toCurrency = toCurrency;
  }
  
  // Save preferences
  Future<void> _savePreferences() async {
    final prefs = await SharedPreferences.getInstance();
    
    await prefs.setString('fromCurrency', _fromCurrency.code);
    await prefs.setString('toCurrency', _toCurrency.code);
  }
  
  // Load conversion history
  Future<void> _loadConversionHistory() async {
    final prefs = await SharedPreferences.getInstance();
    
    final historyJson = prefs.getString('conversionHistory');
    if (historyJson != null && historyJson.isNotEmpty) {
      try {
        // Split the string by the pipe character to get individual conversions
        List<Map<String, dynamic>> decodedHistory = [];
        
        // Process each conversion entry
        for (String item in historyJson.split('|')) {
          if (item.isEmpty) continue;
          
          // Create a map for this conversion
          Map<String, dynamic> conversion = {};
          
          // Split by comma to get key-value pairs
          for (String pair in item.split(',')) {
            if (pair.isEmpty) continue;
            
            // Split by colon to separate key and value
            List<String> keyValue = pair.split(':');
            if (keyValue.length == 2) {
              String key = keyValue[0];
              String value = keyValue[1];
              
              // Convert numeric values appropriately
              if (key == 'amount' || key == 'convertedAmount' || key == 'rate') {
                conversion[key] = double.tryParse(value) ?? 0.0;
              } else if (key == 'timestamp') {
                conversion[key] = int.tryParse(value) ?? 0;
              } else {
                conversion[key] = value;
              }
            }
          }
          
          if (conversion.isNotEmpty) {
            decodedHistory.add(conversion);
          }
        }
        
        _conversionHistory = decodedHistory;
      } catch (e) {
        // If there's an error parsing, just use an empty list
        _conversionHistory = [];
      }
    }
  }
  
  // Save conversion history
  Future<void> _saveConversionHistory() async {
    final prefs = await SharedPreferences.getInstance();
    
    final historyJson = _conversionHistory.map((conversion) => 
      conversion.entries.map((entry) => 
        '${entry.key}:${entry.value}'
      ).join(',')
    ).join('|');
    
    await prefs.setString('conversionHistory', historyJson);
  }
}
