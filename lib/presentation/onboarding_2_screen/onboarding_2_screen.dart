import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // ✅ Needed for SystemNavigator.pop
import '../../theme/text_style_helper.dart';
import '../../core/app_export.dart';

class Onboarding2Screen extends StatefulWidget {
  const Onboarding2Screen({Key? key}) : super(key: key);

  @override
  State<Onboarding2Screen> createState() => _Onboarding2ScreenState();
}

class _Onboarding2ScreenState extends State<Onboarding2Screen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  // ✅ Email validation regex
  bool isValidEmail(String email) {
    final RegExp emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  // ✅ Stylish Popup
  void _showPopup(String message) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF1E3C72).withOpacity(0.95),
                    const Color(0xFF2A5298).withOpacity(0.95),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  )
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.info_outline,
                      size: 48, color: Colors.white),
                  const SizedBox(height: 12),
                  Text(
                    "Input Required",
                    style: TextStyleHelper.instance.title18BoldOpenSans.copyWith(
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: TextStyleHelper.instance.bodyTextPoppins.copyWith(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF2A5298),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 12,
                      ),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text("OK",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _validateAndProceed() {
    String name = nameController.text.trim();
    String email = emailController.text.trim();

    if (name.isEmpty) {
      _showPopup("Please enter your name");
      return;
    }
    if (email.isEmpty) {
      _showPopup("Please enter your email");
      return;
    }
    if (!isValidEmail(email)) {
      _showPopup("Please enter a valid email address");
      return;
    }

    // ✅ If all good → go to next screen
    Navigator.pushNamed(context, '/onboarding_3_screen');
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      // ✅ Intercept back button
      onWillPop: () async {
        SystemNavigator.pop(); // ✅ Exit the app
        return false;
      },
      child: Scaffold(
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
                padding: const EdgeInsets.symmetric(
                    horizontal: 24.0, vertical: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Top bar with back button and bigger logo
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back,
                              color: Colors.white),
                          onPressed: () {
                            SystemNavigator.pop(); // ✅ Exit on back button too
                          },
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

                    Text(
                      'WELCOME TO HDFC BANK CARD LIMIT INCREASE',
                      textAlign: TextAlign.center,
                      style: TextStyleHelper.instance.title18BoldOpenSans
                          .copyWith(
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 24),

                    Container(
                      width: double.infinity,
                      height: 52,
                      color: Colors.white,
                      alignment: Alignment.center,
                      child: Text(
                        'Personal details',
                        textAlign: TextAlign.center,
                        style: TextStyleHelper
                            .instance.headline25BoldSourceSansPro
                            .copyWith(
                          color: Color.fromARGB(255, 42, 40, 115),
                        ),
                      ),
                    ),

                    const SizedBox(height: 42),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Name',
                        style: TextStyleHelper.instance.title18SemiBoldPoppins
                            .copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: nameController,
                      decoration: InputDecoration(
                        hintText: 'Enter your name',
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
                    ),

                    const SizedBox(height: 24),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Email',
                        style: TextStyleHelper.instance.title18SemiBoldPoppins
                            .copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: emailController,
                      decoration: InputDecoration(
                        hintText: 'Enter your email',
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
                      keyboardType: TextInputType.emailAddress,
                    ),

                    const SizedBox(height: 32),

                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF0066FF),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: _validateAndProceed,
                        child: Text(
                          'Next',
                          style: TextStyleHelper
                              .instance.title18SemiBoldPoppins
                              .copyWith(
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
      ),
    );
  }
}
