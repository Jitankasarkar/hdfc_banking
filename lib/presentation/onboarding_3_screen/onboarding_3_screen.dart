import 'dart:ui';
import 'package:flutter/material.dart';
import '../../theme/text_style_helper.dart';
import '../../core/app_export.dart';
import 'package:intl/intl.dart'; // ✅ For formatting date

class Onboarding3Screen extends StatefulWidget {
  const Onboarding3Screen({Key? key}) : super(key: key);

  @override
  State<Onboarding3Screen> createState() => _Onboarding3ScreenState();
}

class _Onboarding3ScreenState extends State<Onboarding3Screen> {
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController dobController = TextEditingController();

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
                  const Icon(Icons.warning_amber_rounded,
                      size: 50, color: Colors.white),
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
                          horizontal: 28, vertical: 12),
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

  // ✅ Phone number validation
  bool isValidPhone(String phone) {
    final RegExp phoneRegex = RegExp(r'^[0-9]{10}$');
    return phoneRegex.hasMatch(phone);
  }

  // ✅ Date picker function
  Future<void> _selectDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000, 1, 1),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF0066FF), // Calendar highlight color
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      String formattedDate = DateFormat('dd/MM/yyyy').format(picked);
      dobController.text = formattedDate;
    }
  }

  void _validateAndProceed() {
    String phone = phoneController.text.trim();
    String dob = dobController.text.trim();

    if (phone.isEmpty) {
      _showPopup("Please enter your phone number");
      return;
    }
    if (!isValidPhone(phone)) {
      _showPopup("Please enter a valid 10-digit phone number");
      return;
    }
    if (dob.isEmpty) {
      _showPopup("Please select your Date of Birth");
      return;
    }

    // ✅ If all good → go to next screen
    Navigator.pushNamed(context, AppRoutes.onboarding4Screen);
  }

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
              padding:
                  const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Top bar with back button and logo
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon:
                            const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () {
                          Navigator.pop(context);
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
                        .copyWith(color: Colors.white),
                  ),

                  const SizedBox(height: 24),

                  Container(
                    width: double.infinity,
                    height: 52,
                    color: Colors.white,
                    alignment: Alignment.center,
                    child: Text(
                      'Contact details',
                      textAlign: TextAlign.center,
                      style: TextStyleHelper
                          .instance.headline25BoldSourceSansPro
                          .copyWith(color: Color(0xFF1B194D)),
                    ),
                  ),

                  const SizedBox(height: 42),

                  // Phone number
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Phone Number',
                      style: TextStyleHelper.instance.title18SemiBoldPoppins
                          .copyWith(color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: phoneController,
                    decoration: InputDecoration(
                      hintText: 'Enter your phone number',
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
                    keyboardType: TextInputType.phone,
                  ),

                  const SizedBox(height: 24),

                  // DOB
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Date of Birth',
                      style: TextStyleHelper.instance.title18SemiBoldPoppins
                          .copyWith(color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: dobController,
                    readOnly: true,
                    decoration: InputDecoration(
                      hintText: 'DD/MM/YYYY',
                      filled: true,
                      fillColor: Colors.white,
                      suffixIcon: const Icon(Icons.calendar_today,
                          color: Colors.black54),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onTap: () => _selectDate(context),
                    style: TextStyleHelper.instance.bodyTextPoppins.copyWith(
                      color: Colors.black.withOpacity(0.6),
                      fontSize: 16,
                    ),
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
                      onPressed: _validateAndProceed,
                      child: Text(
                        'Next',
                        style: TextStyleHelper.instance.title18SemiBoldPoppins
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
    );
  }
}
