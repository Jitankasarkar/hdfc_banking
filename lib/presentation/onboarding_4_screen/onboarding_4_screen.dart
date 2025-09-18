import 'package:flutter/material.dart';
import '../../theme/text_style_helper.dart';
import '../../core/app_export.dart';
import '../onboarding_5_screen/onboarding_5_screen.dart';

class Onboarding4Screen extends StatelessWidget {
  const Onboarding4Screen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromARGB(255, 18, 18, 29),
              Color.fromARGB(255, 27, 42, 101),
            ],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Top bar
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.arrow_back, color: Colors.white),
                            onPressed: () => Navigator.pop(context),
                          ),
                          Image.asset(
                            'assets/images/img_hdfc_logo_1.png',
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                        ],
                      ),

                      const SizedBox(height: 40),

                      // Welcome text
                      Text(
                        'WELCOME TO HDFC BANK CARD LIMIT INCREASE',
                        textAlign: TextAlign.center,
                        style: TextStyleHelper.instance.title18BoldOpenSans.copyWith(color: Colors.white),
                      ),

                      const SizedBox(height: 24),

                      // Customer details bar
                      Container(
                        width: double.infinity,
                        height: 52,
                        color: Colors.white,
                        alignment: Alignment.center,
                        child: Text(
                          'Card details',
                          style: TextStyleHelper.instance.headline25BoldSourceSansPro.copyWith(
                            color: const Color(0xFF1B194D),
                          ),
                        ),
                      ),

                      const SizedBox(height: 32),

                      // Buttons
                      Column(
                        children: [
                          _buildOptionButton(context, screenWidth, 'DEBIT CARD', 'DEBIT'),
                          const SizedBox(height: 20),
                          _buildOptionButton(context, screenWidth, 'CREDIT CARD', 'CREDIT'),
                          const SizedBox(height: 20),
                          _buildOptionButton(context, screenWidth, 'NET BANKING', 'NET BANKING'),
                        ],
                      ),

                      const SizedBox(height: 170),
                    ],
                  ),
                ),
              ),

              // Positioned card at the bottom
              Positioned(
                left: 24,
                right: 24,
                bottom: -20,
                child: Container(
                  width: double.infinity,
                  height: 380,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      'assets/images/hdfc_card.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOptionButton(BuildContext context, double width, String text, String cardType) {
    return SizedBox(
      width: width * 0.5,
      height: 48,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => Onboarding5Screen(cardType: cardType),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color.fromARGB(255, 191, 199, 252),
          foregroundColor: const Color(0xFF1B194D),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Text(text, style: const TextStyle(fontSize: 16)),
      ),
    );
  }
}
