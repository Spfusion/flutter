import 'package:currency_converter/services/currency_provider.dart';
import 'package:currency_converter/widgets/glassmorphic_widgets.dart';
import 'package:currency_converter/widgets/history_list.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Widget buildHistoryTab(
  Animation<double> scaleAnimation,
  Animation<double> rotationAnimation,
) {
    return Consumer<CurrencyProvider>(
      builder: (context, provider, child) {
        final screenSize = MediaQuery.of(context).size;
        final isSmallScreen = screenSize.width < 360 || screenSize.height < 600;
        final padding = isSmallScreen ? 12.0 : 16.0;
        final spacing = isSmallScreen ? 16.0 : 24.0;
        
        return Column(
          children: [
            // Logo at the top
            Padding(
              padding: EdgeInsets.only(top: padding, bottom: spacing),
              child: ScaleTransition(
                scale: scaleAnimation,
                child: RotationTransition(
                  turns: rotationAnimation,
                  child: Container(
                    width: isSmallScreen ? 60.0 : 80.0,
                    height: isSmallScreen ? 60.0 : 80.0,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Icon(
                        Icons.history,
                        size: isSmallScreen ? 30.0 : 40.0,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            
            // History list
            const Expanded(
              child: GlassmorphicCard(
                opacity: 0.2,
                borderRadius: 16,
                padding: EdgeInsets.zero,
                child: HistoryList(),
              ),
            ),
            
            // Clear history button
            if (provider.conversionHistory.isNotEmpty)
              Padding(
                padding: EdgeInsets.all(padding),
                child: ElevatedButton(
                  onPressed: () {
                    provider.clearHistory();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.withOpacity(0.8),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: isSmallScreen ? 12 : 16),
                    minimumSize: Size(double.infinity, isSmallScreen ? 48 : 56),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 8,
                  ),
                  child: Text(
                    'Clear History',
                    style: TextStyle(
                      fontSize: isSmallScreen ? 14 : 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

