import 'package:flutter/material.dart';

class ExchangeRate {
  final String base;
  final Map<String, double> rates;
  final DateTime timestamp;

  ExchangeRate({
    required this.base,
    required this.rates,
    required this.timestamp,
  });

  factory ExchangeRate.fromJson(Map<String, dynamic> json) {
    Map<String, double> ratesMap = {};
    
    if (json['rates'] != null) {
      json['rates'].forEach((key, value) {
        // Handle both integer and double values in the API response
        if (value is int) {
          ratesMap[key] = value.toDouble();
        } else if (value is double) {
          ratesMap[key] = value;
        } else {
          // Try to parse as double if it's a string
          try {
            ratesMap[key] = double.parse(value.toString());
          } catch (e) {
          debugPrint('Failed to parse rate for $key: $value');
          }
        }
      });
   
    }

    final baseCode = json['base'] ?? json['base_code'] ?? 'USD';
    final timestamp = json['timestamp'] != null 
        ? DateTime.fromMillisecondsSinceEpoch(json['timestamp'] is String 
            ? int.parse(json['timestamp']) * 1000 
            : (json['timestamp'] as int) * 1000)
        : DateTime.now();
    
   
    
    return ExchangeRate(
      base: baseCode,
      rates: ratesMap,
      timestamp: timestamp,
    );
  }

  double convert(double amount, String from, String to) {
    if (from == base && rates.containsKey(to)) {
      return amount * rates[to]!;
    } else if (rates.containsKey(from) && rates.containsKey(to)) {
      // Convert from the source currency to the base currency first, then to the target currency
      double amountInBase = amount / rates[from]!;
      return amountInBase * rates[to]!;
    } else if (from == base && to == base) {
      return amount;
    } else if (from == to) {
      return amount;
    } else if (from == base) {
      // If the target currency is not in rates, we can't convert
      return 0.0;
    } else if (to == base) {
      // Convert from the source currency to the base currency
      return amount / rates[from]!;
    }
    
    return 0.0;
  }
}
