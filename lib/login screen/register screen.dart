import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:async';

import '../Profile page/terms and condition.dart';
import 'login page.dart';
import 'basic_info_screen.dart'; // Import basic info screen

const Color _primaryPurple = Color(0xff742B88);

class SplashToLoginWrapper extends StatefulWidget {
  const SplashToLoginWrapper({super.key});

  @override
  State<SplashToLoginWrapper> createState() => _SplashToLoginWrapperState();
}

class _SplashToLoginWrapperState extends State<SplashToLoginWrapper> {
  @override
  Widget build(BuildContext context) {
    return const registerscreen();
  }
}

class registerscreen extends StatefulWidget {
  const registerscreen({super.key});

  @override
  State<registerscreen> createState() => _registerscreenState();
}

class _registerscreenState extends State<registerscreen> {
  final _formKey = GlobalKey<FormState>();
  bool _showOtpScreen = false;
  bool _otpVerified = false;
  bool _agreeToTerms = false;

  late TextEditingController _mobileController;
  late List<TextEditingController> _otpControllers;

  int _secondsRemaining = 30;
  late Timer _timer;
  bool _canResend = false;
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _mobileController = TextEditingController();
    _otpControllers = List.generate(6, (index) => TextEditingController());
  }

  String _getMaskedContact(String input) {
    if (input.length <= 3) return input;
    String last3 = input.substring(input.length - 3);
    return '+91******$last3';
  }

  void _startTimer() {
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(oneSec, (Timer timer) {
      if (_secondsRemaining == 0) {
        setState(() {
          timer.cancel();
          _canResend = true;
        });
      } else {
        setState(() {
          _secondsRemaining--;
        });
      }
    });
  }

  void _resendOTP() {
    setState(() {
      _secondsRemaining = 30;
      _canResend = false;
    });
    _startTimer();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('OTP has been resent')),
    );
  }

  @override
  void dispose() {
    _mobileController.dispose();
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    if (mounted && _timer.isActive) {
      _timer.cancel();
    }
    _navigationTimer?.cancel();
    super.dispose();
  }

  // UI only - No API
  void _sendOtp() {
    // Show OTP screen
    setState(() {
      _showOtpScreen = true;
    });
    
    // Start timer for resend
    _startTimer();
    
    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('OTP sent successfully')),
    );
  }

  // UI only - No API
  void _verifyOtp() {
    // Check if all OTP fields are filled
    bool isValid = true;
    for (var controller in _otpControllers) {
      if (controller.text.isEmpty) {
        isValid = false;
        break;
      }
    }

    if (!isValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter complete OTP')),
      );
      return;
    }

    // Show OTP verification success
    setState(() {
      _otpVerified = true;
    });

    // Cancel timer
    _timer.cancel();
    
    // Show success message (no delay here)
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('OTP Verified Successfully')),
    );

    // Wait 2 seconds then navigate to BasicInfoScreen
    _navigationTimer = Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => BasicInfoScreen(
            mobileNumber: _mobileController.text,
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: _showOtpScreen && !_otpVerified
          ? AppBar(
              backgroundColor: _primaryPurple,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => setState(() {
                  _showOtpScreen = false;
                  if (_timer.isActive) {
                    _timer.cancel();
                  }
                }),
              ),
              title: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'OTP Verification',
                  style: TextStyle(
                    backgroundColor: _primaryPurple,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: MediaQuery.of(context).size.width * 0.050,
                  ),
                ),
              ),
            )
          : null,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: _showOtpScreen ? _buildOtpScreen() : _buildRegistrationScreen(),
      ),
    );
  }

  Widget _buildRegistrationScreen() {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final bodyTextColor = theme.textTheme.bodyMedium?.color;
    final textFieldFillColor = isDarkMode ? theme.cardColor : Colors.white;
    final hintTextColor = isDarkMode ? Colors.grey[400] : Colors.black54;
    final dividerColor = isDarkMode ? Colors.grey[700] : Colors.grey;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: Icon(Icons.arrow_back, color: bodyTextColor),
                onPressed: () => Navigator.of(context).pop(),
              ),
              Image.asset(
                'assets/splash screen.png',
                height: screenHeight * 0.05,
                width: screenWidth * 0.4,
                fit: BoxFit.contain,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Hello!',
            style: GoogleFonts.lato(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: bodyTextColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Register To Get Started',
            style: GoogleFonts.lato(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: bodyTextColor,
            ),
          ),
          Container(
            width: double.infinity,
            height: screenHeight * 0.3,
            alignment: Alignment.center,
            child: Image.asset(
              'assets/register image.png',
              width: screenWidth * 0.7,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            'Enter Mobile Number',
            style: GoogleFonts.lato(
              fontSize: screenWidth * 0.04,
              color: _primaryPurple,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),

          TextFormField(
            controller: _mobileController,
            style: TextStyle(color: bodyTextColor),
            keyboardType: TextInputType.phone,
            maxLength: 10,
            decoration: InputDecoration(
              labelText: 'Mobile Number',
              labelStyle: GoogleFonts.lato(
                fontSize: screenWidth * 0.04,
                color: hintTextColor,
              ),
              prefix: const Padding(
                padding: EdgeInsets.only(right: 8.0),
                child: Text('+91', style: TextStyle(color: _primaryPurple)),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: isDarkMode ? Colors.white : const Color(0xFF4285F4),
                ),
              ),
              filled: true,
              fillColor: textFieldFillColor,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 14,
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your mobile number';
              }
              if (value.length != 10) {
                return 'Please enter valid 10-digit mobile number';
              }
              return null;
            },
          ),
          const SizedBox(height: 8),

          Row(
            children: [
              Checkbox(
                value: _agreeToTerms,
                onChanged: (value) {
                  setState(() {
                    _agreeToTerms = value ?? false;
                  });
                },
                activeColor: _primaryPurple,
                checkColor: isDarkMode ? Colors.black : Colors.white,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PrivacyPolicyScreen(),
                    ),
                  );
                },
                child: Text(
                  'I Agree to terms and Conditions',
                  style: GoogleFonts.lato(
                    fontSize: screenWidth * 0.04,
                    color: _primaryPurple,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate() && _agreeToTerms) {
                  _sendOtp();
                } else if (!_agreeToTerms) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please agree to terms and conditions'),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _primaryPurple,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'Send OTP',
                style: GoogleFonts.lato(fontSize: 16, color: Colors.white),
              ),
            ),
          ),
          SizedBox(height: screenHeight * 0.03),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(child: Divider(color: dividerColor, thickness: 1)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Text(
                  'or login with',
                  style: TextStyle(color: hintTextColor, fontSize: 14.0),
                ),
              ),
              Expanded(child: Divider(color: dividerColor, thickness: 1)),
            ],
          ),
          SizedBox(height: screenHeight * 0.02),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Image.asset('assets/icons/google.png', height: 33, width: 32),
              Image.asset('assets/icons/Facebook.png', height: 33, width: 32),
              Image.asset('assets/icons/apple.png', height: 33, width: 32),
              Image.asset('assets/icons/phonere.png', height: 33, width: 32),
            ],
          ),
          SizedBox(height: screenHeight * 0.03),
          Center(
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Already have a Account',
                    style: GoogleFonts.lato(
                      color: hintTextColor,
                      fontSize: screenWidth * 0.035,
                    ),
                  ),
                  WidgetSpan(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const loginpage(),
                          ),
                        );
                      },
                      child: Text(
                        ' Login',
                        style: GoogleFonts.lato(
                          color: Colors.blueAccent,
                          fontWeight: FontWeight.bold,
                          fontSize: screenWidth * 0.035,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOtpScreen() {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final bodyTextColor = theme.textTheme.bodyMedium?.color;
    final hintTextColor = isDarkMode ? Colors.grey[400] : Colors.grey;
    final otpFieldBorderColor = isDarkMode ? Colors.grey[600] : Colors.grey;

    if (_otpVerified) {
      return Container(
        color: Colors.white,
        height: screenHeight * 0.9,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                'assets/gif/tickbox.gif',
                width: screenWidth * 0.4,
                height: screenHeight * 0.2,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 16),
              Text(
                'OTP Verified!',
                style: GoogleFonts.lato(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: _primaryPurple,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Redirecting to next page...',
                style: GoogleFonts.lato(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      children: [
        SizedBox(height: screenHeight * 0.02),
        Container(
          width: double.infinity,
          height: screenHeight * 0.3,
          alignment: Alignment.center,
          child: Image.asset(
            'assets/OTP image.png',
            width: screenWidth * 0.6,
            fit: BoxFit.contain,
          ),
        ),
        SizedBox(height: screenHeight * 0.02),
        Center(
          child: Text(
            'OTP Verification',
            style: GoogleFonts.lato(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: bodyTextColor,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Center(
          child: Text(
            'Enter OTP sent to ${_getMaskedContact(_mobileController.text)}',
            style: TextStyle(fontSize: 16, color: hintTextColor),
          ),
        ),
        const SizedBox(height: 30),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(6, (index) {
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 1.0),
                  child: SizedBox(
                    height: screenWidth * 0.20,
                    width: screenHeight * 0.30,
                    child: TextField(
                      controller: _otpControllers[index],
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      maxLength: 1,
                      style: GoogleFonts.lato(
                        fontSize: screenWidth * 0.06,
                        fontWeight: FontWeight.bold,
                        color: bodyTextColor,
                      ),
                      decoration: InputDecoration(
                        counterText: '',
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: otpFieldBorderColor!,
                            width: 2,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: otpFieldBorderColor,
                            width: 1,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: theme.primaryColor,
                            width: 2,
                          ),
                        ),
                      ),
                      onChanged: (value) {
                        if (value.length == 1 && index < 5) {
                          FocusScope.of(context).nextFocus();
                        } else if (value.isEmpty && index > 0) {
                          FocusScope.of(context).previousFocus();
                        }
                      },
                    ),
                  ),
                ),
              );
            }),
          ),
        ),

        const SizedBox(height: 8),
        if (!_canResend)
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                ' $_secondsRemaining seconds',
                style: GoogleFonts.lato(fontSize: 14, color: Colors.green),
              ),
            ],
          ),
        const SizedBox(height: 20),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "Didn't Receive OTP?",
                style: GoogleFonts.lato(
                  fontSize: screenWidth * 0.05,
                  color: bodyTextColor,
                ),
              ),
              WidgetSpan(
                child: GestureDetector(
                  onTap: _canResend ? _resendOTP : null,
                  child: Text(
                    ' Resend OTP',
                    style: GoogleFonts.lato(
                      fontSize: screenWidth * 0.04,
                      color: _canResend ? _primaryPurple : hintTextColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 40),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _verifyOtp,
            style: ElevatedButton.styleFrom(
              backgroundColor: _primaryPurple,
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'Verify & Proceed',
              style: GoogleFonts.lato(fontSize: 16, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}