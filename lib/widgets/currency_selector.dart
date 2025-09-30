import 'package:flutter/material.dart';
import '../models/currency.dart';
import 'currency_selector_search_sheet.dart';

class CurrencySelector extends StatelessWidget {
  final String label;
  final Currency selectedCurrency;
  final List<Currency> currencies;
  final Function(Currency) onChanged;

  const CurrencySelector({
    super.key,
    required this.label,
    required this.selectedCurrency,
    required this.currencies,
    required this.onChanged,
  });

  void _showCurrencySearch(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return CurrencySearchSheet(
          currencies: currencies,
          selectedCurrency: selectedCurrency,
          onChanged: onChanged,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => _showCurrencySearch(context),
          child: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).brightness == Brightness.dark
                ? Colors.white
                : Colors.black,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            child: Row(
              children: [
                Text(selectedCurrency.flag, style: const TextStyle(fontSize: 20)),
                const SizedBox(width: 8),
                Text(selectedCurrency.code, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    '- ${selectedCurrency.name}',
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(Icons.search, color: Theme.of(context).colorScheme.primary),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
