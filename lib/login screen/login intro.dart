import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'login page.dart';
import 'register screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {

    final Color primaryColor = Theme.of(context).primaryColor;

    final Color bodyTextColor = Theme.of(context).textTheme.bodyMedium?.color ?? (Theme.of(context).brightness == Brightness.dark ? Colors.white : const Color(0xFF444444));
    final Color cardColor = Theme.of(context).cardColor;

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenWidth < 600;


    return Scaffold(

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(9.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Padding(
                padding: EdgeInsets.only(
                  top: screenHeight * 0.05,

                ),
                child: Image.asset(
                  'assets/splash screen.png',
                  width: screenWidth * 0.6,
                  height: screenWidth * 0.5 * (9/15),
                  fit: BoxFit.contain,
                ),
              ),

              Padding(
                padding: EdgeInsets.only(left: screenWidth * 0.05),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome!\nYour World, Just A Tap Away.',
                      style: GoogleFonts.lato (

                        color: bodyTextColor,
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.01),
                  ],
                ),
              ),
              SizedBox(height: screenHeight * 0.05),
              Center(
                child: Padding(
                  padding: EdgeInsets.only(bottom: screenHeight * 0.05),
                  child: Image.asset(
                    'assets/register image.png',
                    width: screenWidth * 0.9,
                    height: screenWidth * 0.9 * (9/9),
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              SizedBox(height: screenHeight * 0.03),


              Align(
                alignment: Alignment.bottomCenter,
                child: Column(
                  children: [

                    Container(
                      width: screenWidth * 0.9,
                      constraints: BoxConstraints(
                        minHeight: screenHeight * 0.06,
                        maxWidth: screenWidth * 0.9,
                      ),
                      decoration: BoxDecoration(

                        color: primaryColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const loginpage()),
                          );
                        },
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                            horizontal: screenWidth * 0.05,
                            vertical: screenHeight * 0.015,
                          ),
                        ),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            'Login',
                            style: GoogleFonts.lato(
                              color: Colors.white,
                              fontSize: isSmallScreen ? 14 : 16,
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.02),


                    Container(
                      width: screenWidth * 0.9,
                      constraints: BoxConstraints(
                        minHeight: screenHeight * 0.06,
                        maxWidth: screenWidth * 0.9,
                      ),
                      decoration: BoxDecoration(

                        color: cardColor,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(

                          color: primaryColor,
                          width: 0.7,
                        ),
                      ),
                      child: TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const registerscreen()),
                          );
                        },
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                            horizontal: screenWidth * 0.05,
                            vertical: screenHeight * 0.015,
                          ),
                        ),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            'Register',
                            style: GoogleFonts.lato(

                              color: primaryColor,
                              fontSize: isSmallScreen ? 14 : 16,
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}