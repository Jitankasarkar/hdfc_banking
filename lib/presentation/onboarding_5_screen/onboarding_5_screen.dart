import 'package:flutter/material.dart';
import '../../theme/text_style_helper.dart';
import '../../core/app_export.dart';

class Onboarding5Screen extends StatefulWidget {
  final String cardType; // ✅ Receive the card type

  const Onboarding5Screen({Key? key, required this.cardType}) : super(key: key);

  @override
  State<Onboarding5Screen> createState() => _Onboarding5ScreenState();
}

class _Onboarding5ScreenState extends State<Onboarding5Screen> {
  final TextEditingController cardNumberController = TextEditingController();
  final TextEditingController expiryController = TextEditingController();
  final TextEditingController cvvController = TextEditingController();

  @override
  Widget build(BuildContext context) {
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
          child: SingleChildScrollView(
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

                  const SizedBox(height: 65),

                  // Dynamic welcome text
                  Text(
                    'WELCOME TO HDFC BANK ${widget.cardType} CARD LIMIT INCREASE',
                    textAlign: TextAlign.center,
                    style: TextStyleHelper.instance.title18BoldOpenSans.copyWith(color: Colors.white),
                  ),

                  const SizedBox(height: 24),

                  // Card details container
                  Container(
                    width: double.infinity,
                    height: 52,
                    color: Colors.white,
                    alignment: Alignment.center,
                    child: Text(
                      'Card details',
                      textAlign: TextAlign.center,
                      style: TextStyleHelper.instance.headline25BoldSourceSansPro.copyWith(
                        color: const Color(0xFF1B194D),
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Card Number field
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Card Number',
                      style: TextStyleHelper.instance.title18SemiBoldPoppins.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: cardNumberController,
                    decoration: InputDecoration(
                      hintText: 'XXXX XXXX XXXX XXXX',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    style: TextStyleHelper.instance.bodyTextPoppins.copyWith(
                      color: Colors.black.withOpacity(0.6),
                      fontSize: 16,
                    ),
                    keyboardType: TextInputType.number,
                  ),

                  const SizedBox(height: 24),

                  // Expiry and CVV
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Expiry Date',
                              style: TextStyleHelper.instance.title18SemiBoldPoppins.copyWith(
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              controller: expiryController,
                              decoration: InputDecoration(
                                hintText: 'MM/YY',
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              style: TextStyleHelper.instance.bodyTextPoppins.copyWith(
                                color: Colors.black.withOpacity(0.6),
                                fontSize: 16,
                              ),
                              keyboardType: TextInputType.datetime,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'CVV',
                              style: TextStyleHelper.instance.title18SemiBoldPoppins.copyWith(
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              controller: cvvController,
                              decoration: InputDecoration(
                                hintText: '123',
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              style: TextStyleHelper.instance.bodyTextPoppins.copyWith(
                                color: Colors.black.withOpacity(0.6),
                                fontSize: 16,
                              ),
                              keyboardType: TextInputType.number,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // Next button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0066FF),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, AppRoutes.onboarding6Screen);
                      },
                      child: Text(
                        'Next',
                        style: TextStyleHelper.instance.title18SemiBoldPoppins.copyWith(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
