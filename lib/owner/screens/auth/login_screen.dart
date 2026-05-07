import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import '../../../main.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController phoneController = TextEditingController();
  final List<FocusNode> otpFocusNodes = List.generate(4, (_) => FocusNode());
  final List<TextEditingController> otpControllers = List.generate(4, (_) => TextEditingController());
  bool otpSent = false;
  String? errorMessage;

  bool isValidPhone(String phone) {
    return phone.length == 10 && int.tryParse(phone) != null;
  }

  bool isValidOtp() {
    return otpControllers.every((c) => c.text.isNotEmpty && int.tryParse(c.text) != null);
  }

  String getOtpValue() {
    return otpControllers.map((c) => c.text).join();
  }

  void showError(String message) {
    setState(() {
      errorMessage = message;
    });
  }

  void onOtpChanged(int index, String value) {
    if (value.isNotEmpty && index < 3) {
      otpFocusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      otpFocusNodes[index - 1].requestFocus();
    }
  }

  @override
  void dispose() {
    phoneController.dispose();
    for (var node in otpFocusNodes) {
      node.dispose();
    }
    for (var controller in otpControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: MediaQuery.of(context).size.height * 0.05),

              // Logo
              const Text(
                "Plugo",
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B5E20),
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "Smart EV Charging",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 30),

              // Main Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      otpSent ? "Verify OTP" : "Owner Login",
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1B5E20),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      otpSent
                          ? "Enter the 4-digit code sent to your phone"
                          : "Enter your phone number to continue",
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 30),

                    if (!otpSent) ...[
                      // Phone Input
                      TextField(
                        controller: phoneController,
                        keyboardType: TextInputType.phone,
                        maxLength: 10,
                        style: const TextStyle(fontSize: 18),
                        decoration: InputDecoration(
                          labelText: "Phone Number",
                          hintText: "Enter 10-digit number",
                          prefixIcon: const Icon(Icons.phone_outlined, color: Color(0xFF1B5E20)),
                          filled: true,
                          fillColor: const Color(0xFFF8F9FA),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: Color(0xFF1B5E20), width: 2),
                          ),
                          counterText: "",
                        ),
                      ),
                    ] else ...[
                      // OTP Input Boxes
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(4, (index) {
                          return Container(
                            width: 55,
                            height: 60,
                            margin: const EdgeInsets.symmetric(horizontal: 8),
                            child: TextField(
                              controller: otpControllers[index],
                              focusNode: otpFocusNodes[index],
                              keyboardType: TextInputType.number,
                              textAlign: TextAlign.center,
                              maxLength: 1,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1B5E20),
                              ),
                              decoration: InputDecoration(
                                counterText: "",
                                filled: true,
                                fillColor: const Color(0xFFF8F9FA),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide.none,
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(color: Color(0xFF1B5E20), width: 2),
                                ),
                              ),
                              onChanged: (value) => onOtpChanged(index, value),
                            ),
                          );
                        }),
                      ),

                      const SizedBox(height: 20),

                      // Change number link
                      Center(
                        child: TextButton(
                          onPressed: () {
                            setState(() {
                              otpSent = false;
                              for (var c in otpControllers) {
                                c.clear();
                              }
                            });
                          },
                          child: const Text(
                            "Change mobile number",
                            style: TextStyle(
                              color: Color(0xFF1B5E20),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],

                    if (errorMessage != null) ...[
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.red[50],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.error_outline, color: Colors.red[700], size: 20),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                errorMessage!,
                                style: TextStyle(color: Colors.red[700], fontSize: 13),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],

                    const SizedBox(height: 30),

                    // Action Button
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1B5E20),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 0,
                        ),
                        onPressed: () {
                          setState(() {
                            errorMessage = null;
                          });

                          if (!otpSent) {
                            if (!isValidPhone(phoneController.text)) {
                              showError("Please enter a valid 10-digit phone number");
                              return;
                            }
                            setState(() {
                              otpSent = true;
                            });
                            // Auto focus first OTP box
                            Future.delayed(const Duration(milliseconds: 100), () {
                              otpFocusNodes[0].requestFocus();
                            });
                          } else {
                            if (!isValidOtp()) {
                              showError("Please enter the 4-digit OTP");
                              return;
                            }
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(builder: (_) => const OwnerHome()),
                              (route) => false,
                            );
                          }
                        },
                        child: Text(
                          otpSent ? "Verify" : "Send OTP",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
  }
}