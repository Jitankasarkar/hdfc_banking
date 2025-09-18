import 'package:flutter/material.dart';
import '../presentation/onboarding_1_screen/onboarding_1_screen.dart';
import '../presentation/onboarding_2_screen/onboarding_2_screen.dart';
import '../presentation/onboarding_3_screen/onboarding_3_screen.dart';
import '../presentation/onboarding_4_screen/onboarding_4_screen.dart';
import '../presentation/onboarding_5_screen/onboarding_5_screen.dart';
import '../presentation/onboarding_6_screen/onboarding_6_screen.dart';

class AppRoutes {
  static const String onboarding1Screen = '/onboarding_1_screen';
  static const String onboarding2Screen = '/onboarding_2_screen';
  static const String onboarding3Screen = '/onboarding_3_screen';
  static const String onboarding4Screen = '/onboarding_4_screen';
  static const String onboarding5Screen = '/onboarding_5_screen';
  static const String onboarding6Screen = '/onboarding_6_screen';

  static const String creditLimitIncreaseScreen = '/credit_limit_increase_screen';
  static const String creditCardOptionsScreen = '/credit_card_options_screen';
  static const String appNavigationScreen = '/app_navigation_screen';

  // ✅ Initial route set to Onboarding1
  static const String initialRoute = onboarding1Screen;

  // ✅ Default routes
  static Map<String, WidgetBuilder> get routes => {
        onboarding1Screen: (context) => const Onboarding1Screen(),
        onboarding2Screen: (context) => const Onboarding2Screen(),
        onboarding3Screen: (context) => const Onboarding3Screen(),
        onboarding4Screen: (context) => const Onboarding4Screen(),
        onboarding5Screen: (context) => const Onboarding5Screen(cardType: 'DEBIT'),
        onboarding6Screen: (context) => const Onboarding6Screen(),
      };

  // ✅ Handle dynamic arguments for Onboarding5
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    if (settings.name == onboarding5Screen) {
      final args = settings.arguments as Map<String, dynamic>?;
      final cardType = args?['cardType'] ?? 'DEBIT';
      return MaterialPageRoute(
        builder: (_) => Onboarding5Screen(cardType: cardType),
      );
    }
    return null; // fallback for unknown routes
  }
}
