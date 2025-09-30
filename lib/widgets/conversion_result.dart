import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/currency.dart';
import 'dart:math' as math;
import '../theme/dynamic_colors.dart';

class ConversionResult extends StatelessWidget {
  final Currency fromCurrency;
  final Currency toCurrency;
  final double amount;
  final double convertedAmount;
  final bool isLoading;
  final String? error;

  const ConversionResult({
    super.key,
    required this.fromCurrency,
    required this.toCurrency,
    required this.amount,
    required this.convertedAmount,
    required this.isLoading,
    this.error,
  });

  @override
  Widget build(BuildContext context) {
    final numberFormat = NumberFormat.currency(
      symbol: toCurrency.symbol,
      decimalDigits: 2,
    );
    
    final screenSize = MediaQuery.of(context).size;
    final isSmallScreen = screenSize.width < 360 || screenSize.height < 600;
    
    return LayoutBuilder(
      builder: (context, constraints) {
        // Responsive sizes based on screen width
        final verticalPadding = isSmallScreen ? 16.0 : 24.0;
        final horizontalPadding = isSmallScreen ? 16.0 : 20.0;
        final borderRadius = isSmallScreen ? 16.0 : 20.0;
        final mainFontSize = constraints.maxWidth < 400 ? 36.0 : 48.0;
        final detailsFontSize = isSmallScreen ? 12.0 : 14.0;
        final badgeSize = isSmallScreen ? 40.0 : 48.0;
        final iconSize = isSmallScreen ? 14.0 : 16.0;
        
        return Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: verticalPadding, horizontal: horizontalPadding),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primary,
                Theme.of(context).colorScheme.secondary,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(borderRadius),
            boxShadow: [
              BoxShadow(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
            ],
          ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Exchange rate
          if (!isLoading && error == null)
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: isSmallScreen ? 8 : 12, 
                vertical: isSmallScreen ? 4 : 6
              ),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(isSmallScreen ? 16 : 20),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      fromCurrency.flag,
                      style: TextStyle(fontSize: isSmallScreen ? 14 : 16),
                    ),
                    SizedBox(width: isSmallScreen ? 2 : 4),
                    Text(
                      '1 ${fromCurrency.code}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: isSmallScreen ? 12 : 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(width: isSmallScreen ? 2 : 4),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: isSmallScreen ? 4 : 8),
                      child: Icon(
                        Icons.arrow_forward,
                        color: Colors.white.withOpacity(0.7),
                        size: iconSize,
                      ),
                    ),
                    SizedBox(width: isSmallScreen ? 2 : 4),
                    Text(
                      toCurrency.flag,
                      style: TextStyle(fontSize: isSmallScreen ? 14 : 16),
                    ),
                    SizedBox(width: isSmallScreen ? 2 : 4),
                    Text(
                      '${(convertedAmount / amount).toStringAsFixed(2)} ${toCurrency.code}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: isSmallScreen ? 12 : 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          
          SizedBox(height: isSmallScreen ? 12 : 16),
          
          // Result
          if (isLoading)
            SizedBox(
              height: isSmallScreen ? 70 : 80,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: isSmallScreen ? 32 : 40,
                    height: isSmallScreen ? 32 : 40,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      backgroundColor: Colors.white.withOpacity(0.2),
                      strokeWidth: isSmallScreen ? 2.5 : 3,
                    ),
                  ),
                  SizedBox(height: isSmallScreen ? 8 : 12),
                  Text(
                    'Fetching rates...',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isSmallScreen ? 12 : 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            )
          else if (error != null)
            Column(
              children: [
                Container(
                  padding: EdgeInsets.all(isSmallScreen ? 8 : 12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.red.withOpacity(0.25)
                      : Colors.red.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.error_outline,
                    color: Colors.white,
                    size: isSmallScreen ? 24 : 32,
                  ),
                ),
                SizedBox(height: isSmallScreen ? 8 : 12),
                Text(
                  'Error: $error',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: isSmallScreen ? 12 : 14,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            )
          else
            Column(
              children: [
                // Currency symbols
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildCurrencyBadge(context, fromCurrency, badgeSize),
                    SizedBox(width: isSmallScreen ? 4 : 8),
                    Container(
                      padding: EdgeInsets.all(isSmallScreen ? 6 : 8),
                      decoration: BoxDecoration(
                        color: DynamicColors.glassBackground(context).withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Transform.rotate(
                        angle: math.pi / 2,
                        child: Icon(
                          Icons.compare_arrows,
                          color: Colors.white,
                          size: iconSize,
                        ),
                      ),
                    ),
                    SizedBox(width: isSmallScreen ? 4 : 8),
                    _buildCurrencyBadge(context, toCurrency, badgeSize),
                  ],
                ),
                
                SizedBox(height: isSmallScreen ? 12 : 16),
                
                // Converted amount
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    numberFormat.format(convertedAmount),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: mainFontSize,
                      fontWeight: FontWeight.bold,
                      letterSpacing: -1,
                    ),
                  ),
                ),
                
                SizedBox(height: isSmallScreen ? 8 : 12),
                
                // Conversion details
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isSmallScreen ? 12 : 16, 
                    vertical: isSmallScreen ? 6 : 8
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(isSmallScreen ? 10 : 12),
                  ),
                  child: Text(
                    '${NumberFormat.currency(symbol: fromCurrency.symbol).format(amount)} ${fromCurrency.code} = ${numberFormat.format(convertedAmount)} ${toCurrency.code}',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: detailsFontSize,
                      fontWeight: FontWeight.w500,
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
  
  Widget _buildCurrencyBadge(BuildContext context, Currency currency, double size) {
    final isSmallBadge = size < 45;
    return Container(
      padding: EdgeInsets.all(isSmallBadge ? 8 : 12),
      decoration: BoxDecoration(
        color: DynamicColors.glassBackground(context).withOpacity(0.2),
        shape: BoxShape.circle,
      ),
      child: Text(
        currency.flag,
        style: TextStyle(fontSize: isSmallBadge ? 16 : 20),
      ),
    );
  }
}
