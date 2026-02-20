import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import '../home screen/home page.dart';
import 'forgetpassword.dart';
import 'privacy policy.dart';
import 'register screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class LoginSuccessScreen extends StatefulWidget {
  const LoginSuccessScreen({super.key});

  @override
  State<LoginSuccessScreen> createState() => _LoginSuccessScreenState();
}

class _LoginSuccessScreenState extends State<LoginSuccessScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Homescreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Align(
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/gif/tickbox.gif',
              width: screenWidth * 0.4,
              height: screenHeight * 0.2,
              fit: BoxFit.contain,
            ),
            Text(
              'Login Successfully!',
              style: GoogleFonts.lato(
                fontSize: 24,
                fontWeight: FontWeight.bold,

                color: theme.primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class loginpage extends StatefulWidget {
  const loginpage({super.key});

  @override
  State<loginpage> createState() => _loginpageState();
}

class _loginpageState extends State<loginpage> {
  bool rememberMe = false;
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _obscureText = true;
  final String _apiUrl = 'https://truebroker.in/web_new/api/m_api/index.php';

  @override
  void initState() {
    super.initState();
    _loadSavedCredentials();
  }

  Future<void> _loadSavedCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _mobileController.text = prefs.getString('saved_mobile') ?? '';
      _passwordController.text = prefs.getString('saved_password') ?? '';
      rememberMe = prefs.getBool('remember_me') ?? false;
    });
  }
  Future<void> _setLoggedIn() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool('isLoggedIn', true);
}


  Future<void> _saveCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    if (rememberMe) {
      await prefs.setString('saved_mobile', _mobileController.text);
      await prefs.setString('saved_password', _passwordController.text);
      await prefs.setBool('remember_me', true);
    } else {
      await prefs.remove('saved_mobile');
      await prefs.remove('saved_password');
      await prefs.setBool('remember_me', false);
    }
  }

  Future<void> _saveUserId(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_id', userId);
    debugPrint('User ID saved to Shared Preferences: $userId');
  }

  Future<void> _signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

      if (googleUser == null) {
        return; // Login cancelled
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final AuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential = await FirebaseAuth.instance
          .signInWithCredential(credential);

      final User? user = userCredential.user;

      if (user != null) {
        debugPrint("✅ Google Login Success: ${user.email}");

        await _setLoggedIn();

Navigator.pushAndRemoveUntil(
  context,
  MaterialPageRoute(builder: (_) => const LoginSuccessScreen()),
  (route) => false,
);

      }
    } catch (e) {
      debugPrint("❌ Google Sign-In Error: $e");

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Google Sign-In failed: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _signInWithFacebook() async {
    try {
      final LoginResult result = await FacebookAuth.instance.login();

      if (result.status == LoginStatus.success) {
        final AuthCredential credential = FacebookAuthProvider.credential(
          result.accessToken!.token,
        );

        final UserCredential userCredential = await FirebaseAuth.instance
            .signInWithCredential(credential);

        final User? user = userCredential.user;

        if (user != null) {
          debugPrint("✅ Facebook Login Success: ${user.email}");

          await _setLoggedIn();

Navigator.pushAndRemoveUntil(
  context,
  MaterialPageRoute(builder: (_) => const LoginSuccessScreen()),
  (route) => false,
);

        }
      } else {
        debugPrint("Facebook Login Cancelled or Failed");
      }
    } catch (e) {
      debugPrint("❌ Facebook Sign-In Error: $e");

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Facebook Sign-In failed: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _signInWithApple() async {
    if (!Platform.isIOS && !Platform.isMacOS) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Apple Sign-In works only on iOS / macOS"),
        ),
      );
      return;
    }

    try {
      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      final oauthCredential = OAuthProvider("apple.com").credential(
        idToken: appleCredential.identityToken,
        accessToken: appleCredential.authorizationCode,
      );

      await FirebaseAuth.instance.signInWithCredential(oauthCredential);

      await _setLoggedIn();

Navigator.pushAndRemoveUntil(
  context,
  MaterialPageRoute(builder: (_) => const LoginSuccessScreen()),
  (route) => false,
);

    } catch (e) {
      debugPrint("Apple error: $e");
    }
  }

  void _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      await _saveCredentials();
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return const Center(child: CircularProgressIndicator());
        },
      );

      try {
        final requestBody = {
          'type': '302',
          'cid': '13051305',
          'ln': '1113',
          'lt': '5453',
          'device_id': '1234',
          'mobile': _mobileController.text,
          'password': _passwordController.text,
        };

        debugPrint('Sending login request with body: $requestBody');

        final response = await http.post(Uri.parse(_apiUrl), body: requestBody);

        Navigator.pop(context);

        print('\n✅ [RESPONSE] Status Code: ${response.statusCode}');
        print('📥 [RESPONSE] Body: ${response.body}');

        if (response.statusCode == 200) {
          final Map<String, dynamic> responseData = json.decode(response.body);

          if (responseData['status'] == true) {
            debugPrint('Login successful. User ID: ${responseData['user_id']}');

            await _saveUserId(responseData['user_id'].toString());

            await _setLoggedIn();

Navigator.pushAndRemoveUntil(
  context,
  MaterialPageRoute(builder: (_) => const LoginSuccessScreen()),
  (route) => false,
);

          } else {
            debugPrint('Login failed: ${responseData['message']}');
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  responseData['message'] ?? 'Login failed. Please try again.',
                ),
                backgroundColor: Colors.red,
              ),
            );
          }
        } else {
          debugPrint('Server error: ${response.statusCode}');
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Server error. Please try again later.'),
              backgroundColor: Colors.red,
            ),
          );
        }
      } catch (e) {
        Navigator.pop(context);
        debugPrint('An error occurred during login: $e');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('An error occurred: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _mobileController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final bodyTextColor = theme.textTheme.bodyMedium?.color;
    final textFieldFillColor = isDarkMode ? theme.cardColor : Colors.white;
    const primaryPurple = Color(0xff742B88);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(screenWidth * 0.06),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: screenHeight * 0.05),

                Row(
                  children: [
                    Text(
                      'Welcome Back!',
                      style: GoogleFonts.lato(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                        color: bodyTextColor,
                      ),
                    ),
                    const SizedBox(width: 2),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Image.asset(
                          'assets/splash screen.png',
                          height: screenHeight * 0.05,
                          width: screenWidth * 0.4,
                          fit: BoxFit.contain,
                        ),
                      ],
                    ),
                  ],
                ),
                Text(
                  'Glad To See Again!',
                  style: GoogleFonts.lato(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: bodyTextColor,
                  ),
                ),
                SizedBox(height: screenHeight * 0.03),

                Center(
                  child: Image.asset(
                    'assets/register image.png',
                    width: screenWidth * 0.7,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(height: screenHeight * 0.02),

                Text(
                  'Enter Login Details',
                  style: GoogleFonts.lato(
                    fontSize: screenWidth * 0.04,
                    fontWeight: FontWeight.w600,
                    color: primaryPurple,
                  ),
                ),
                SizedBox(height: screenHeight * 0.03),

                TextFormField(
                  controller: _mobileController,
                  keyboardType: TextInputType.phone,
                  style: TextStyle(color: bodyTextColor),
                  decoration: InputDecoration(
                    labelText: 'Enter Mobile Number',
                    labelStyle: GoogleFonts.lato(
                      color: isDarkMode
                          ? Colors.grey[400]
                          : const Color(0xFF888888),
                      fontSize: screenWidth * 0.035,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(screenWidth * 0.03),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(screenWidth * 0.03),
                      borderSide: BorderSide(
                        color: isDarkMode
                            ? Colors.white
                            : const Color(0xFF4285F4),
                      ),
                    ),
                    filled: true,
                    fillColor: textFieldFillColor,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.04,
                      vertical: screenHeight * 0.02,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Mobile Number is required';
                    }
                    if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
                      return 'Please enter a valid 10-digit mobile number';
                    }
                    return null;
                  },
                ),
                SizedBox(height: screenHeight * 0.02),

                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscureText,
                  style: TextStyle(color: bodyTextColor),
                  decoration: InputDecoration(
                    labelText: 'Enter Password',
                    labelStyle: GoogleFonts.lato(
                      color: isDarkMode
                          ? Colors.grey[400]
                          : const Color(0xFF888888),
                      fontSize: screenWidth * 0.035,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(screenWidth * 0.03),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(screenWidth * 0.03),
                      borderSide: BorderSide(
                        color: isDarkMode
                            ? Colors.white
                            : const Color(0xFF4285F4),
                      ),
                    ),
                    filled: true,
                    fillColor: textFieldFillColor,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.04,
                      vertical: screenHeight * 0.02,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureText ? Icons.visibility_off : Icons.visibility,
                        color: theme.iconTheme.color,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscureText = !_obscureText;
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password is required';
                    }
                    if (value.length < 8) {
                      return 'Password must be at least 8 characters';
                    }
                    if (!RegExp(
                      r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]+$',
                    ).hasMatch(value)) {
                      return 'Password must contain letters, numbers & special characters';
                    }
                    return null;
                  },
                ),
                SizedBox(height: screenHeight * 0.015),

                Row(
                  children: [
                    SizedBox(
                      width: screenWidth * 0.08,
                      child: Checkbox(
                        value: rememberMe,
                        onChanged: (bool? value) {
                          setState(() {
                            rememberMe = value ?? false;
                          });
                        },
                        activeColor: primaryPurple,
                        checkColor: isDarkMode ? Colors.black : Colors.white,
                      ),
                    ),
                    SizedBox(width: screenWidth * 0.01),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Remember Me',
                            style: GoogleFonts.lato(
                              color: isDarkMode
                                  ? Colors.grey[400]
                                  : const Color(0xFF666666),
                              fontSize: screenWidth * 0.035,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ForgotPasswordScreen(),
                                ),
                              );
                            },
                            child: Text(
                              'Forget Password',
                              style: GoogleFonts.lato(
                                color: Colors.blueAccent,
                                fontSize: screenWidth * 0.035,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: screenHeight * 0.025),

                SizedBox(
                  width: double.infinity,
                  height: screenHeight * 0.06,
                  child: ElevatedButton(
                    onPressed: _handleLogin,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryPurple,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(screenWidth * 0.03),
                      ),
                    ),
                    child: Text(
                      'Login',
                      style: GoogleFonts.lato(
                        fontSize: screenWidth * 0.04,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: screenHeight * 0.03),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: Divider(
                        color: isDarkMode ? Colors.grey[700] : Colors.grey,
                        thickness: 1,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.03,
                      ),
                      child: Text(
                        'or login with',
                        style: GoogleFonts.lato(
                          color: isDarkMode
                              ? Colors.grey[400]
                              : const Color(0xFF666666),
                          fontSize: screenWidth * 0.035,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        color: isDarkMode ? Colors.grey[700] : Colors.grey,
                        thickness: 1,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: screenHeight * 0.03),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    GestureDetector(
                      onTap: _signInWithGoogle,
                      child: Image.asset(
                        'assets/icons/google.png',
                        height: 33,
                        width: 32,
                      ),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: _signInWithFacebook,
                      child: Image.asset(
                        'assets/icons/Facebook.png',
                        height: 33,
                        width: 32,
                      ),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: _signInWithApple,
                      child: Image.asset(
                        'assets/icons/apple.png',
                        height: 33,
                        width: 32,
                      ),
                    ),

                    const SizedBox(width: 10),
                    Image.asset(
                      'assets/icons/phonere.png',
                      height: 33,
                      width: 32,
                    ),
                  ],
                ),
                SizedBox(height: screenHeight * 0.03),

                Center(
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'New Register? please ',
                          style: GoogleFonts.lato(
                            color: isDarkMode
                                ? Colors.grey[400]
                                : const Color(0xFF666666),
                            fontSize: screenWidth * 0.035,
                          ),
                        ),
                        WidgetSpan(
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => registerscreen(),
                                ),
                              );
                            },
                            child: Text(
                              ' Register',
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
                SizedBox(height: screenHeight * 0.015),
                Center(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PrivacyPolicyScreen(),
                        ),
                      );
                    },
                    child: Text(
                      'T&Cs Privacy policy',
                      style: GoogleFonts.lato(
                        color: Colors.blueAccent,
                        fontSize: screenWidth * 0.035,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: screenHeight * 0.05),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
