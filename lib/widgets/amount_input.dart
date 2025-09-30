import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/currency.dart';

class AmountInput extends StatelessWidget {
  final TextEditingController controller;
  final Function(String) onChanged;
  final Currency currency;

  const AmountInput({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.currency,
  });

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isSmallScreen = screenSize.width < 360 || screenSize.height < 600;
    
    return LayoutBuilder(
      builder: (context, constraints) {
        // Responsive font and padding sizes
        final labelFontSize = isSmallScreen ? 14.0 : 16.0;
        final flagFontSize = isSmallScreen ? 18.0 : 20.0;
        final codeFontSize = isSmallScreen ? 13.0 : 14.0;
        final inputFontSize = constraints.maxWidth < 400 ? 18.0 : 22.0;
        final prefixFontSize = constraints.maxWidth < 400 ? 16.0 : 18.0;
        final containerPadding = isSmallScreen ? 12.0 : 16.0;
        final currencyPadding = EdgeInsets.symmetric(
          horizontal: isSmallScreen ? 8 : 12, 
          vertical: isSmallScreen ? 6 : 8
        );
        
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: EdgeInsets.all(containerPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Amount',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: labelFontSize,
                ),
              ),
              SizedBox(height: isSmallScreen ? 8 : 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Flexible(
                    flex: 0,
                    child: Container(
                      padding: currencyPadding,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            currency.flag,
                            style: TextStyle(fontSize: flagFontSize),
                          ),
                          SizedBox(width: isSmallScreen ? 4 : 8),
                          Text(
                            currency.code,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.primary,
                              fontSize: codeFontSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: isSmallScreen ? 8 : 12),
                  Flexible(
                    flex: 1,
                    child: TextField(
                      controller: controller,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                      ],
                      onChanged: onChanged,
                      decoration: InputDecoration(
                        hintText: 'Enter amount',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
                          ),
                        ),
                        
                        prefixText: currency.symbol,
                        prefixStyle: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: prefixFontSize,
                        ),
                      ),
                      style: TextStyle(
                        fontSize: inputFontSize,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
