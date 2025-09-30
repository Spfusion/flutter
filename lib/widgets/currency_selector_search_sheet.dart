import 'package:flutter/material.dart';
import '../theme/dynamic_colors.dart';
import '../models/currency.dart';

class CurrencySearchSheet extends StatefulWidget {
  final List<Currency> currencies;
  final Currency selectedCurrency;
  final Function(Currency) onChanged;

  const CurrencySearchSheet({
    required this.currencies,
    required this.selectedCurrency,
    required this.onChanged,
    super.key,
  });

  @override
  State<CurrencySearchSheet> createState() => _CurrencySearchSheetState();
}

class _CurrencySearchSheetState extends State<CurrencySearchSheet> {
  late List<Currency> filtered;
  String query = '';

  @override
  void initState() {
    super.initState();
    filtered = widget.currencies;
  }

  void _search(String q) {
    setState(() {
      query = q;
      filtered = widget.currencies.where((c) =>
        c.code.toLowerCase().contains(q.toLowerCase()) ||
        c.name.toLowerCase().contains(q.toLowerCase())
      ).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      builder: (context, controller) {
        return Container(
          decoration: BoxDecoration(
            color: isDark ? Theme.of(context).colorScheme.surface : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            boxShadow: [
              BoxShadow(
                color: colorScheme.primary.withOpacity(0.08),
                blurRadius: 16,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: TextField(
                  autofocus: true,
                  decoration: InputDecoration(
                    hintText: 'Search currency or country',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: isDark ? Colors.grey[850] : Colors.grey[200],
                    contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: _search,
                ),
              ),
              Expanded(
                child: filtered.isEmpty
                    ? Center(
                        child: Text('No results', style: TextStyle(color: colorScheme.onSurface.withOpacity(0.6))),
                      )
                    : ListView.builder(
                        controller: controller,
                        itemCount: filtered.length,
                        itemBuilder: (context, i) {
                          final c = filtered[i];
                          return ListTile(
                            leading: Text(c.flag, style: const TextStyle(fontSize: 22)),
                            title: Text('${c.code} - ${c.name}'),
                            selected: c.code == widget.selectedCurrency.code,
                            onTap: () {
                              widget.onChanged(c);
                              Navigator.pop(context);
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
