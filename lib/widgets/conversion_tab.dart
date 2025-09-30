import 'package:currency_converter/services/currency_provider.dart';
import 'package:currency_converter/widgets/amount_input.dart';
import 'package:currency_converter/widgets/conversion_result.dart';
import 'package:currency_converter/widgets/currency_selector.dart';
import 'package:currency_converter/widgets/glassmorphic_widgets.dart';
import 'package:currency_converter/widgets/rate_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

Widget buildConverterTab(
  
  
  Animation<double> scaleAnimation,
  Animation<double> rotationAnimation,
  TextEditingController amountController,
) {
  return Consumer<CurrencyProvider>(
    builder: (context, provider, child) {
      final screenSize = MediaQuery.of(context).size;
      final isSmallScreen = screenSize.width < 360 || screenSize.height < 600;
      final padding = isSmallScreen ? 12.0 : 16.0;
      final spacing = isSmallScreen ? 16.0 : 24.0;

      return SingleChildScrollView(
        padding: EdgeInsets.all(padding),
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Logo size based on screen width
            final logoSize = constraints.maxWidth < 400 ? 60.0 : 80.0;
            final iconSize = constraints.maxWidth < 400 ? 30.0 : 40.0;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // App logo at the top
                Center(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: spacing),
                    child: ScaleTransition(
                      scale: scaleAnimation,
                      child: RotationTransition(
                        turns: rotationAnimation,
                        child: Container(
                          width: logoSize,
                          height: logoSize,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Theme.of(context)
                                    .colorScheme
                                    .primary
                                    .withOpacity(0.5),
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: Center(
                            child: Icon(
                              Icons.currency_exchange,
                              size: iconSize,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                ScaleTransition(
                  scale: scaleAnimation,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Amount input
                      GlassmorphicCard(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Amount',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                              SizedBox(height: spacing),
                              AmountInput(
                                controller: amountController,
                                onChanged: (value) {
                                  if (value.isNotEmpty) {
                                    provider.setAmount(double.parse(value));
                                  } else {
                                    provider.setAmount(0);
                                  }
                                },
                                currency: provider.fromCurrency,
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: spacing),

                      // Currency selectors
                      GlassmorphicCard(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Select Currencies',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                              SizedBox(height: spacing),
                              constraints.maxWidth > 600
                                  ? Row(
                                      children: [
                                        Expanded(
                                          child: CurrencySelector(
                                            label: 'From',
                                            selectedCurrency:
                                                provider.fromCurrency,
                                            currencies:
                                                provider.availableCurrencies,
                                            onChanged: (currency) {
                                              provider
                                                  .setFromCurrency(currency);
                                            },
                                          ),
                                        ),

                                        // Swap button
                                        Container(
                                          margin: EdgeInsets.symmetric(
                                              horizontal:
                                                  isSmallScreen ? 8 : 16),
                                          decoration: BoxDecoration(
                                            color: Theme.of(context)
                                                .colorScheme
                                                .primary
                                                .withOpacity(0.1),
                                            shape: BoxShape.circle,
                                          ),
                                          child: IconButton(
                                            icon: const Icon(Icons.swap_horiz),
                                            color: Theme.of(context)
                                                .colorScheme
                                                .primary,
                                            onPressed: () {
                                              provider.swapCurrencies();
                                            },
                                          ),
                                        ),

                                        // To currency
                                        Expanded(
                                          child: CurrencySelector(
                                            label: 'To',
                                            selectedCurrency:
                                                provider.toCurrency,
                                            currencies:
                                                provider.availableCurrencies,
                                            onChanged: (currency) {
                                              provider.setToCurrency(currency);
                                            },
                                          ),
                                        ),
                                      ],
                                    )
                                  : Column(
                                      children: [
                                        CurrencySelector(
                                          label: 'From',
                                          selectedCurrency:
                                              provider.fromCurrency,
                                          currencies:
                                              provider.availableCurrencies,
                                          onChanged: (currency) {
                                            provider.setFromCurrency(currency);
                                          },
                                        ),

                                        // Swap button
                                        Container(
                                          margin: const EdgeInsets.symmetric(
                                              vertical: 12),
                                          decoration: BoxDecoration(
                                            color: Theme.of(context)
                                                .colorScheme
                                                .primary
                                                .withOpacity(0.1),
                                            shape: BoxShape.circle,
                                          ),
                                          child: IconButton(
                                            icon: const Icon(Icons.swap_vert),
                                            color: Theme.of(context)
                                                .colorScheme
                                                .primary,
                                            onPressed: () {
                                              provider.swapCurrencies();
                                            },
                                          ),
                                        ),

                                        // To currency
                                        CurrencySelector(
                                          label: 'To',
                                          selectedCurrency: provider.toCurrency,
                                          currencies:
                                              provider.availableCurrencies,
                                          onChanged: (currency) {
                                            provider.setToCurrency(currency);
                                          },
                                        ),
                                      ],
                                    ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: spacing),

                      // Conversion result
                      GlassmorphicCard(
  borderRadius: 24,
  opacity: 0.18,
  gradientColors: [
    Theme.of(context).colorScheme.primary.withOpacity(0.12),
    Theme.of(context).colorScheme.secondary.withOpacity(0.10)
  ],
  child: Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Theme.of(context).colorScheme.primary.withOpacity(0.5),
          Theme.of(context).colorScheme.secondary.withOpacity(0.5),
        ],
      ),
      boxShadow: [
        BoxShadow(
          color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Padding(
      padding: const EdgeInsets.all(20.0),
      child: ConversionResult(
        fromCurrency: provider.fromCurrency,
        toCurrency: provider.toCurrency,
        amount: provider.amount,
        convertedAmount: provider.convertedAmount,
        isLoading: provider.isLoading,
        error: provider.error,
      ),
    ),
  ),
),

                      SizedBox(height: spacing),

                      // Convert button
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Theme.of(context)
                                  .colorScheme
                                  .primary
                                  .withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: provider.isLoading
                              ? null
                              : () async {
                                  await provider.saveConversion();
                                  ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        behavior: SnackBarBehavior.floating,
                                        backgroundColor: Theme.of(context)
                                            .colorScheme
                                            .secondary
                                            .withOpacity(0.95),
                                        elevation: 8,
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(16)),
                                        duration: const Duration(seconds: 2),
                                        content: const Row(
                                          children: [
                                            Icon(Icons.check_circle,
                                                color: Colors.white, size: 28),
                                            SizedBox(width: 16),
                                            Expanded(
                                              child: Text(
                                                'Conversion saved!',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 16,
                                                  fontFamily: 'Montserrat',
                                                  letterSpacing: 0.5,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                Theme.of(context).colorScheme.primary,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            minimumSize: const Size(double.infinity, 60),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 0,
                          ),
                          child: AnimatedScale(
                            scale: provider.isLoading ? 0.98 : 1.0,
                            duration: const Duration(milliseconds: 140),
                            curve: Curves.easeOutBack,
                            child: const Text(
                              'Save Conversion',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                fontFamily: 'Montserrat',
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: spacing),

                      // Exchange rate chart
                      if (provider.exchangeRate != null && !provider.isLoading)
                        GlassmorphicCard(
                          borderRadius: 20,
                          opacity: 0.22,
                          gradientColors: [
                            Colors.white.withOpacity(0.14),
                            Theme.of(context)
                                .colorScheme
                                .primary
                                .withOpacity(0.10)
                          ],
                          child: Padding(
                            padding:
                                EdgeInsets.all(isSmallScreen ? 12.0 : 16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Exchange Rate Chart',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                  ),
                                ),
                                SizedBox(height: spacing),
                                RateChart(
                                  fromCurrency: provider.fromCurrency,
                                  toCurrency: provider.toCurrency,
                                  rate: provider.exchangeRate!
                                          .rates[provider.toCurrency.code] ??
                                      0.0,
                                ),
                              ],
                            ),
                          ),
                        ),

                      // Last updated
                      if (provider.exchangeRate != null)
                        Padding(
                          padding:
                              const EdgeInsets.only(top: 16.0, bottom: 8.0),
                          child: GlassmorphicCard(
                            opacity: 0.7,
                            borderRadius: 12,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 12.0, horizontal: 16.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.update,
                                    size: 16,
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Last updated: ${DateFormat('MMM d, yyyy HH:mm').format(provider.exchangeRate!.timestamp)}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface
                                          .withOpacity(0.7),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      );
    },
  );
}
