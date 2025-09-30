import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../services/currency_provider.dart';

class HistoryList extends StatelessWidget {
  const HistoryList({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CurrencyProvider>(context);
    final history = provider.conversionHistory;

    if (history.isEmpty) {
      final theme = Theme.of(context);
      return Center(
        child: Text(
          'No conversion history yet',
          style: TextStyle(
            fontSize: 17,
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    }

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: history.length,
            itemBuilder: (context, index) {
              final item = history[index];
              final fromCurrency = item['fromCurrency'] as String;
              final toCurrency = item['toCurrency'] as String;
              final amount = item['amount'] as double;
              final convertedAmount = item['convertedAmount'] as double;
              final rate = item['rate'] as double;
              final timestamp = DateTime.fromMillisecondsSinceEpoch(
                item['timestamp'] as int,
              );

              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '$fromCurrency → $toCurrency',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            DateFormat('MMM d, yyyy HH:mm').format(timestamp),
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${amount.toStringAsFixed(2)} $fromCurrency = ${convertedAmount.toStringAsFixed(2)} $toCurrency',
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Rate: 1 $fromCurrency = ${rate.toStringAsFixed(4)} $toCurrency',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        
      ],
    );
  }
}
