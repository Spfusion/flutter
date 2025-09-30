import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:async';
import 'dart:math' as math;
import '../services/currency_provider.dart';
import '../widgets/glassmorphic_widgets.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  // Animation controllers
  late AnimationController _rotationController;
  late AnimationController _scaleController;
  late AnimationController _fadeController;
  
  // Animations
  late Animation<double> _rotationAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  
  @override
  void initState() {
    super.initState();
    
    // Initialize animation controllers
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    
    // Create animations
    _rotationAnimation = Tween<double>(
      begin: 0,
      end: 2 * math.pi,
    ).animate(CurvedAnimation(
      parent: _rotationController,
      curve: Curves.easeInOut,
    ));
    
    _scaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    ));
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    ));
    
    // Start animations
    _rotationController.repeat();
    _scaleController.forward();
    _fadeController.forward();
    
    // Initialize provider and navigate to home screen
    _initializeAndNavigate();
  }
  
  Future<void> _initializeAndNavigate() async {
    // Initialize provider
    await Future.delayed(const Duration(milliseconds: 300));
    if (mounted) {
      await Provider.of<CurrencyProvider>(context, listen: false).initialize();
    }
    
    // Navigate to home screen after delay
    await Future.delayed(const Duration(seconds: 3));
    if (mounted) {
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => const HomeScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0);
            const end = Offset.zero;
            const curve = Curves.easeInOutCubic;
            
            var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
            var offsetAnimation = animation.drive(tween);
            
            return SlideTransition(position: offsetAnimation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 800),
        ),
      );
    }
  }
  
  @override
  void dispose() {
    _rotationController.dispose();
    _scaleController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenSize = MediaQuery.of(context).size;
    final isSmallScreen = screenSize.width < 360 || screenSize.height < 600;
    
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [
                    const Color(0xFF0F172A),
                    const Color(0xFF1E293B),
                  ]
                : [
                    colorScheme.primary.withOpacity(0.8),
                    colorScheme.secondary,
                  ],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
            // Background bubbles
            Positioned.fill(
              child: CustomPaint(
                painter: BubblesPainter(
                  color: Colors.white.withOpacity(0.1),
                  bubbleCount: 30,
                ),
              ),
            ),
            
            // Content
            Center(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  // Calculate responsive sizes
                  final logoSize = constraints.maxWidth < 400 ? 100.0 : 120.0;
                  final iconSize = constraints.maxWidth < 400 ? 50.0 : 60.0;
                  final titleFontSize = constraints.maxWidth < 400 ? 24.0 : 28.0;
                  final subtitleFontSize = constraints.maxWidth < 400 ? 14.0 : 16.0;
                  
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Logo animation
                      ScaleTransition(
                        scale: _scaleAnimation,
                        child: RotationTransition(
                          turns: _rotationAnimation,
                          child: Container(
                            width: logoSize,
                            height: logoSize,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: colorScheme.primary.withOpacity(0.5),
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
                      
                      SizedBox(height: isSmallScreen ? 20 : 40),
                  
                      // App name
                      FadeTransition(
                        opacity: _fadeAnimation,
                        child: GlassmorphicCard(
                          opacity: 0.2,
                          padding: EdgeInsets.symmetric(
                            vertical: isSmallScreen ? 12 : 16, 
                            horizontal: isSmallScreen ? 24 : 32
                          ),
                          child: Column(
                            children: [
                              Text(
                                'Currency Converter',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: titleFontSize,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.2,
                                ),
                              ),
                              SizedBox(height: isSmallScreen ? 4 : 8),
                              Text(
                                'Fast & Beautiful',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.8),
                                  fontSize: subtitleFontSize,
                                  letterSpacing: 2,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      SizedBox(height: isSmallScreen ? 40 : 60),
                  
                      // Loading indicator
                      FadeTransition(
                        opacity: _fadeAnimation,
                        child: SizedBox(
                          width: isSmallScreen ? 32 : 40,
                          height: isSmallScreen ? 32 : 40,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: isSmallScreen ? 2.5 : 3,
                            backgroundColor: Colors.white.withOpacity(0.2),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            
            // Version text
            Positioned(
              bottom: isSmallScreen ? 16 : 30,
              left: 0,
              right: 0,
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Text(
                  'v1.0.0',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: isSmallScreen ? 12 : 14,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),);
  }
}
