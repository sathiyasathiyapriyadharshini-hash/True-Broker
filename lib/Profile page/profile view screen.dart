import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io';

import '../Listing page/My whish screen.dart';
import '../provider/theme_provider.dart';
import '../Add property/List property screen.dart';
import '../Listing page/My listing screen.dart';

import '../login screen/login page.dart';
import 'Profile edit.dart';
import 'change password.dart';
import 'helpcenterscreen.dart';
import 'language.dart';
import 'payment_screen.dart';
import 'profile_edit_screen.dart';
import 'terms and condition.dart';

class profileviewscreen extends StatefulWidget {
  const profileviewscreen({super.key});

  @override
  State<profileviewscreen> createState() => _profileviewscreenState();
}

class _profileviewscreenState extends State<profileviewscreen> {
  int _selectedIndex = 0;
  bool pushNotifications = true;
  bool emailNotifications = true;

  // Personal Information kept
  Map<String, String> personalInfo = {
    "Email": "sheikabdullah@example.com",
    "Phone": "+91 9876543210",
    "Location": "Coimbatore",
  };

  String _userName = "KARTHICK";
  File? _currentProfileFile;
  final ImageProvider _defaultProfileImage = const AssetImage(
    "assets/home.jpg",
  );

  final ImagePicker _picker = ImagePicker();
  Future<void> _logoutAndClearSession(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();

    // 🔴 Clear login session
    await prefs.remove('isLoggedIn');

    // (Optional) Clear user-specific data
    await prefs.remove('user_id');

    // 🔁 Go to login & remove all previous routes
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const loginpage()),
      (route) => false,
    );
  }

  Future<void> _pickImage(
    ImageSource source,
    Function(File?) onImageSelected,
  ) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(source: source);
      if (pickedFile != null) {
        onImageSelected(File(pickedFile.path));
      } else {
        onImageSelected(null);
      }
    } catch (e) {
      debugPrint("Image picking failed: $e");
      onImageSelected(null);
    }
  }

  void _showFullProfilePicture(
    BuildContext context,
    File? profileFile,
    ImageProvider defaultImage,
  ) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.black,
          insetPadding: EdgeInsets.zero,
          elevation: 0,
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProfileEdit()),
              );
            },
          ),
        );
      },
    );
  }

  void _showCircleProfilePicture(
    BuildContext context,
    File? profileFile,
    ImageProvider defaultImage,
  ) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        final screenWidth = MediaQuery.of(context).size.width;
        final squareSize = screenWidth * 0.85;

        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: Center(
            child: GestureDetector(
              onTap: () {
                Navigator.of(context).pop();
                _showFullProfilePicture(context, profileFile, defaultImage);
              },
              child: Container(
                width: squareSize,
                height: squareSize,
                color: Colors.transparent,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.0),
                  child: profileFile != null
                      ? Image.file(profileFile, fit: BoxFit.cover)
                      : Image(image: defaultImage, fit: BoxFit.cover),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildImageSourceButton(
    BuildContext context,
    bool isDark,
    Color primaryColor,
    IconData icon,
    String text,
    VoidCallback onTap,
  ) {
    return Center(
      child: InkWell(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 12),
          decoration: BoxDecoration(
            border: Border.all(color: Theme.of(context).dividerColor),
            borderRadius: BorderRadius.circular(16),
            color: primaryColor.withOpacity(isDark ? 0.2 : 0.1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: primaryColor),
              const SizedBox(width: 8),
              Text(
                text,
                style: GoogleFonts.lato(
                  color: primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showImageSourceSelection(
    BuildContext context,
    Color primaryColor,
    Function(File?) onImageSelected,
  ) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext sheetContext) {
        final isDark = Theme.of(sheetContext).brightness == Brightness.dark;

        return Container(
          decoration: BoxDecoration(
            color: Theme.of(sheetContext).cardColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    "Select Image Source",
                    style: GoogleFonts.lato(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                ),
                _buildImageSourceButton(
                  sheetContext,
                  isDark,
                  primaryColor,
                  Icons.camera_alt,
                  'Open Camera & Take Photo',
                  () {
                    Navigator.pop(sheetContext);
                    _pickImage(ImageSource.camera, onImageSelected);
                  },
                ),
                const SizedBox(height: 10),
                _buildImageSourceButton(
                  sheetContext,
                  isDark,
                  primaryColor,
                  Icons.folder_open,
                  'Select from Gallery/Files',
                  () {
                    Navigator.pop(sheetContext);
                    _pickImage(ImageSource.gallery, onImageSelected);
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDarkMode = themeProvider.themeMode == ThemeMode.dark;

    final primaryColor = Theme.of(context).primaryColor;
    final scaffoldBackgroundColor = Theme.of(context).scaffoldBackgroundColor;
    final cardColor = Theme.of(context).cardColor;
    final textColor =
        Theme.of(context).textTheme.bodyLarge?.color ??
        (isDarkMode ? Colors.white : const Color(0xFF444444));

    final dividerColor = isDarkMode ? Colors.white12 : Colors.grey.shade300;

    final size = MediaQuery.of(context).size;
    final screenWidth = size.width;
    final bool isSmall = screenWidth < 600;
    final bool isMedium = screenWidth >= 600 && screenWidth < 900;

    final fontSize = size.width * 0.037;
    final titleFontSize = size.width * 0.04;
    final iconSize = size.width * 0.07;

    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // TOP PROFILE HEADER
            Stack(
              children: [
                Container(
                  width: size.width,
                  padding: EdgeInsets.symmetric(vertical: size.height * 0.025),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF7E3295), Color(0xFF5D0079)],
                    ),
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(25),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        children: [
                          GestureDetector(
                            onTap: () {
                              _showCircleProfilePicture(
                                context,
                                _currentProfileFile,
                                _defaultProfileImage,
                              );
                            },
                            child: Container(
                              width: size.width * 0.24,
                              height: size.width * 0.24,
                              decoration: BoxDecoration(
                                color: Theme.of(context).cardColor,
                                shape: BoxShape.circle,
                              ),
                              child: ClipOval(
                                child: _currentProfileFile != null
                                    ? Image.file(
                                        _currentProfileFile!,
                                        fit: BoxFit.cover,
                                      )
                                    : Image(
                                        image: _defaultProfileImage,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                              return Center(
                                                child: Icon(
                                                  Icons.person,
                                                  size: size.width * 0.15,
                                                  color: Colors.grey.shade300,
                                                ),
                                              );
                                            },
                                      ),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: GestureDetector(
                              onTap: () {
                                _showImageSourceSelection(
                                  context,
                                  primaryColor,
                                  (File? selectedImage) {
                                    if (selectedImage != null) {
                                      setState(() {
                                        _currentProfileFile = selectedImage;
                                      });
                                    }
                                  },
                                );
                              },

                              child: Container(
                                height: size.width * 0.09,
                                width: size.width * 0.09,
                                decoration: BoxDecoration(
                                  color: cardColor,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: primaryColor,
                                    width: 2,
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(size.width * 0.015),
                                  child: Image.asset(
                                    "assets/icons/edit.png",
                                    height: size.width * 0.05,
                                    width: size.width * 0.05,
                                    color: isDarkMode
                                        ? Colors.white
                                        : primaryColor,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: size.height * 0.01),
                      Text(
                        _userName,
                        style: GoogleFonts.lato(
                          fontSize: size.width * 0.05,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: size.height * 0.008),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: size.width * 0.04,
                          vertical: size.height * 0.004,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          "Premium Buyer",
                          style: GoogleFonts.lato(
                            fontSize: fontSize,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      SizedBox(height: size.height * 0.008),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.star,
                            color: Colors.yellow,
                            size: size.width * 0.07,
                          ),
                          SizedBox(width: size.width * 0.02),
                          Text(
                            "4.8",
                            style: GoogleFonts.lato(
                              fontSize: fontSize * 0.95,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: size.height * 0.015,
                  right: size.width * 0.04,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Image.asset(
                      "assets/icons/close.png",
                      height: size.width * 0.07,
                      width: size.width * 0.07,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),

            // PROFILE / SETTINGS SWITCH
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                decoration: BoxDecoration(
                  color: cardColor,
                  border: Border.all(
                    color: isDarkMode ? Colors.white24 : Colors.grey,
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(5),
                ),
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedIndex = 0;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            gradient: _selectedIndex == 0
                                ? const LinearGradient(
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                    colors: [
                                      Color(0xffEBC9F5),
                                      Color(0xffFFFFFF),
                                    ],
                                  )
                                : null,
                            color: _selectedIndex == 0
                                ? null
                                : Colors.transparent,
                            border: Border.all(color: primaryColor, width: 1.0),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Center(
                            child: Text(
                              "Profile",
                              style: GoogleFonts.lato(
                                fontSize: 14,
                                color: const Color(0xff742B88),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedIndex = 1;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            gradient: _selectedIndex == 1
                                ? const LinearGradient(
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                    colors: [
                                      Color(0xffEBC9F5),
                                      Color(0xffFFFFFF),
                                    ],
                                  )
                                : null,
                            color: _selectedIndex == 1
                                ? null
                                : Colors.transparent,
                            border: Border.all(color: primaryColor, width: 1.0),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Center(
                            child: Text(
                              "Settings",
                              style: GoogleFonts.lato(
                                fontSize: 14,
                                color: primaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // MAIN CONTENT (Profile or Settings)
            Expanded(
              child: IndexedStack(
                index: _selectedIndex,
                children: [
                  // ---------------- PROFILE TAB ----------------
                  ListView(
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.05,
                    ),
                    physics: const BouncingScrollPhysics(),
                    children: [
                      SizedBox(height: size.height * 0.03),

                      // Personal Information header + fields
                      _sectionHeader(
                        "Personal Information",
                        titleFontSize,
                        primaryColor,
                        textColor,
                      ),

                      _infoRowWithImage(
                        "assets/icons/mail.png",
                        personalInfo["Email"]!,
                        fontSize,
                        iconSize,
                        primaryColor,
                        textColor,
                        isDarkMode,
                      ),
                      _infoRowWithImage(
                        "assets/icons/phone.png",
                        personalInfo["Phone"]!,
                        fontSize,
                        iconSize,
                        primaryColor,
                        textColor,
                        isDarkMode,
                      ),
                      _infoRowWithImage(
                        "assets/icons/location.png",
                        personalInfo["Location"]!,
                        fontSize,
                        iconSize,
                        primaryColor,
                        textColor,
                        isDarkMode,
                      ),

                      SizedBox(height: size.height * 0.03),

                      // Row: Wishlist + My Listings buttons
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const WhishlistScreen(),
                                  ),
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  vertical: size.height * 0.028,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: Colors.grey.shade300,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    Icon(
                                      Icons.favorite_border,
                                      color: primaryColor,
                                      size: size.width * 0.075,
                                    ),
                                    SizedBox(height: 6),
                                    Text(
                                      "Wishlist",
                                      style: GoogleFonts.lato(
                                        fontSize: size.width * 0.038,
                                        fontWeight: FontWeight.w700,
                                        color: primaryColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: size.width * 0.035),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => MyListingsScreen(),
                                  ),
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  vertical: size.height * 0.028,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: Colors.grey.shade300,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    Icon(
                                      Icons.home_work_outlined,
                                      color: primaryColor,
                                      size: size.width * 0.075,
                                    ),
                                    SizedBox(height: 6),
                                    Text(
                                      "My Listings",
                                      style: GoogleFonts.lato(
                                        fontSize: size.width * 0.038,
                                        fontWeight: FontWeight.w700,
                                        color: primaryColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: size.height * 0.03),
                    ],
                  ),

                  // ---------------- SETTINGS TAB ----------------
                  ListView(
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.05,
                    ),
                    physics: const BouncingScrollPhysics(),
                    children: [
                      SizedBox(height: size.height * 0.02),
                      Padding(
                        padding: EdgeInsets.only(bottom: size.height * 0.01),
                        child: Text(
                          "Account Settings",
                          style: GoogleFonts.lato(
                            fontSize: titleFontSize,
                            fontWeight: FontWeight.w600,
                            color: primaryColor,
                          ),
                        ),
                      ),
                      _buildSwitchTile(
                        "assets/icons/notification.png",
                        "Push Notifications",
                        pushNotifications,
                        (val) {
                          setState(() => pushNotifications = val);
                        },
                        iconSize,
                        fontSize,
                        primaryColor,
                        textColor,
                        isDarkMode,
                      ),
                      Divider(color: dividerColor),
                      _buildSwitchTile(
                        "assets/icons/mail.png",
                        "Email Notifications",
                        emailNotifications,
                        (val) {
                          setState(() => emailNotifications = val);
                        },
                        iconSize,
                        fontSize,
                        primaryColor,
                        textColor,
                        isDarkMode,
                      ),
                      Divider(color: dividerColor),
                      _buildSwitchTile(
                        "assets/icons/darkmode.png",
                        "Dark Mode",
                        isDarkMode,
                        (val) {
                          Provider.of<ThemeProvider>(
                            context,
                            listen: false,
                          ).toggleTheme(val);
                        },
                        iconSize,
                        fontSize,
                        primaryColor,
                        textColor,
                        isDarkMode,
                      ),
                      Divider(color: dividerColor),
                      _buildListTile(
                        "assets/icons/password.png",
                        "Change Password",
                        iconSize,
                        fontSize,
                        primaryColor,
                        textColor,
                        isDarkMode,
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const MobileNumberScreen(),
                            ),
                          );
                        },
                      ),
                      Divider(color: dividerColor),
                      _buildListTile(
                        "assets/icons/payment.png",
                        "Payment Methods",
                        iconSize,
                        fontSize,
                        primaryColor,
                        textColor,
                        isDarkMode,
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const PaymentScreen(),
                            ),
                          );
                        },
                      ),
                      Divider(color: dividerColor),
                      _buildListTile(
                        "assets/icons/language.png",
                        "Language",
                        iconSize,
                        fontSize,
                        primaryColor,
                        textColor,
                        isDarkMode,
                        () {
                          Navigator.of(context, rootNavigator: true).push(
                            MaterialPageRoute(
                              builder: (_) => const LanguageSelectionScreen(),
                            ),
                          );
                        },
                      ),

                      Divider(color: dividerColor),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: size.height * 0.01,
                        ),
                        child: Text(
                          "Support",
                          style: GoogleFonts.lato(
                            fontSize: titleFontSize,
                            fontWeight: FontWeight.w600,
                            color: primaryColor,
                          ),
                        ),
                      ),
                      _buildListTile(
                        "assets/icons/help.png",
                        "Help Center",
                        iconSize,
                        fontSize,
                        primaryColor,
                        textColor,
                        isDarkMode,
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const HelpCenterScreen(),
                            ),
                          );
                        },
                      ),
                      Divider(color: dividerColor),
                      _buildListTile(
                        "assets/icons/terms.png",
                        "Terms of Service",
                        iconSize,
                        fontSize,
                        primaryColor,
                        textColor,
                        isDarkMode,
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const PrivacyPolicyScreen(),
                            ),
                          );
                        },
                      ),
                      Divider(color: dividerColor),
                      ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: size.width * 0.03,
                        ),
                        horizontalTitleGap: 12,
                        leading: Image.asset(
                          "assets/icons/settings.png",
                          height: iconSize,
                          width: iconSize,
                          color: isDarkMode ? null : null,
                        ),
                        title: Text(
                          "App Version",
                          style: GoogleFonts.lato(
                            fontSize: fontSize,
                            color: textColor,
                          ),
                        ),
                        trailing: Text(
                          "1.2.4",
                          style: GoogleFonts.lato(
                            fontSize: fontSize,
                            color: textColor,
                          ),
                        ),
                      ),
                      Divider(color: dividerColor),
                      ListTile(
                        dense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 0,
                        ),
                        horizontalTitleGap: 12,
                        leading: Image.asset(
                          "assets/icons/logout.png",
                          height: iconSize,
                          width: iconSize,
                        ),
                        title: Text(
                          "Logout",
                          style: GoogleFonts.lato(
                            fontSize: fontSize,
                            color: textColor,
                          ),
                        ),
                        onTap: () {
                          _showLogoutDialog(context, primaryColor, cardColor);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(
    String title,
    double fontSize,
    Color primaryColor,
    Color textColor,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.lato(
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
            color: primaryColor,
          ),
        ),
        GestureDetector(
          onTap: () async {
            if (title == "Personal Information") {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EditProfileScreen(
                    name: _userName,
                    personalInfo: personalInfo,
                    profileFile: _currentProfileFile,
                    defaultImage: _defaultProfileImage,
                  ),
                ),
              );

              if (result != null) {
                setState(() {
                  _userName = result["name"];
                  personalInfo["Email"] = result["Email"];
                  personalInfo["Phone"] = result["Phone"];
                  personalInfo["Location"] = result["Location"];
                  _currentProfileFile = result["image"];
                });
              }
            }
          },

          child: Row(
            children: [
              Text(
                "Edit",
                style: GoogleFonts.lato(
                  fontSize: fontSize - 2,
                  fontWeight: FontWeight.w500,
                  color: textColor.withOpacity(0.7),
                ),
              ),
              const SizedBox(width: 4),
              Icon(Icons.edit, color: textColor.withOpacity(0.7), size: 18),
            ],
          ),
        ),
      ],
    );
  }

  void _showEditDialog(
    String section,
    Map<String, String> currentValues,
    Color primaryColor,
    Color textColor,
  ) {
    Map<String, TextEditingController> controllers = {};
    currentValues.forEach((key, value) {
      controllers[key] = TextEditingController(text: value);
    });

    showDialog(
      context: context,
      builder: (context) {
        final dialogColor = Theme.of(context).dialogBackgroundColor;

        return AlertDialog(
          backgroundColor: dialogColor,
          title: Text(
            "Edit $section",
            style: GoogleFonts.lato(color: textColor),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: currentValues.keys.map((key) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        key,
                        style: GoogleFonts.lato(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: textColor.withOpacity(0.9),
                        ),
                      ),
                      const SizedBox(height: 4),
                      TextField(
                        controller: controllers[key],
                        keyboardType: _getKeyboardType(key),
                        style: TextStyle(color: textColor),
                        decoration: InputDecoration(
                          hintText: "Enter $key",
                          hintStyle: TextStyle(
                            color: textColor.withOpacity(0.5),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          border: const OutlineInputBorder(),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: textColor.withOpacity(0.4),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: primaryColor,
                              width: 2.0,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel", style: TextStyle(color: primaryColor)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
              onPressed: () {
                setState(() {
                  Map<String, String> updatedValues = {};
                  controllers.forEach((key, controller) {
                    updatedValues[key] = controller.text;
                  });

                  if (section == "Personal Information") {
                    personalInfo = updatedValues;
                  }
                  debugPrint("Saved changes for $section: $updatedValues");
                });
                Navigator.pop(context);
              },
              child: Text("Save", style: GoogleFonts.lato(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  TextInputType _getKeyboardType(String key) {
    if (key.toLowerCase().contains('email')) return TextInputType.emailAddress;
    if (key.toLowerCase().contains('phone')) return TextInputType.phone;
    if (key.toLowerCase().contains('budget')) return TextInputType.number;
    return TextInputType.text;
  }

  Map<String, String> _getCurrentValue(String section) {
    switch (section) {
      case "Personal Information":
        return personalInfo;
      default:
        return {};
    }
  }

  Widget _infoRowWithImage(
    String assetPath,
    String text,
    double fontSize,
    double iconSize,
    Color primaryColor,
    Color textColor,
    bool isDarkMode, {
    Widget? child,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: Row(
        children: [
          Image.asset(
            assetPath,
            height: iconSize,
            width: iconSize,
            color: isDarkMode ? null : null,
          ),
          const SizedBox(width: 10),
          Expanded(
            child:
                child ??
                Text(
                  text,
                  style: GoogleFonts.lato(
                    fontSize: fontSize,
                    fontWeight: FontWeight.bold,
                    color: textColor.withOpacity(0.9),
                  ),
                ),
          ),
        ],
      ),
    );
  }

  Widget _chip(
    String label,
    double fontSize,
    Color primaryColor,
    bool isDarkMode,
  ) {
    final chipTextColor = isDarkMode ? Colors.white : primaryColor;
    final chipBackgroundColor = isDarkMode
        ? primaryColor
        : primaryColor.withOpacity(0.1);
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: chipBackgroundColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: GoogleFonts.lato(fontSize: fontSize, color: chipTextColor),
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required String assetPath,
    required String label,
    required Color color,
    required double fontSize,
    required Color textColor,
  }) {
    return TextButton.icon(
      onPressed: () {},
      icon: Image.asset(
        assetPath,
        width: MediaQuery.of(context).size.width * 0.045,
        height: MediaQuery.of(context).size.width * 0.045,
        color: color,
      ),
      label: Text(
        label,
        style: GoogleFonts.lato(
          color: textColor.withOpacity(0.8),
          fontSize: fontSize,
        ),
      ),
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }

  Widget _buildSwitchTile(
    String iconPath,
    String title,
    bool value,
    Function(bool) onChanged,
    double iconSize,
    double fontSize,
    Color primaryColor,
    Color textColor,
    bool isDarkMode,
  ) {
    return ListTile(
      dense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
      horizontalTitleGap: 12,
      leading: Image.asset(
        iconPath,
        height: iconSize,
        width: iconSize,
        color: isDarkMode ? null : null,
      ),
      title: Text(
        title,
        style: GoogleFonts.lato(fontSize: fontSize, color: textColor),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: primaryColor,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }

  Widget _buildListTile(
    String iconPath,
    String title,
    double iconSize,
    double fontSize,
    Color primaryColor,
    Color textColor,
    bool isDarkMode,
    VoidCallback onTap,
  ) {
    return ListTile(
      dense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
      horizontalTitleGap: 12,
      leading: Image.asset(
        iconPath,
        height: iconSize,
        width: iconSize,
        color: isDarkMode ? null : null,
      ),
      title: Text(
        title,
        style: GoogleFonts.lato(fontSize: fontSize, color: textColor),
      ),
      onTap: onTap,
    );
  }

  void _showLogoutDialog(
    BuildContext context,
    Color primaryColor,
    Color cardColor,
  ) {
    final dialogColor = Theme.of(context).dialogBackgroundColor;
    final textColor =
        Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          backgroundColor: dialogColor,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Are you sure, do you want to logout?",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.lato(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: primaryColor,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 12,
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        "No",
                        style: GoogleFonts.lato(color: Colors.white),
                      ),
                    ),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: primaryColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 12,
                        ),
                      ),
                      onPressed: () async {
                        Navigator.pop(context); // close dialog first
                        await _logoutAndClearSession(context);
                      },

                      child: Text(
                        "Yes",
                        style: GoogleFonts.lato(color: primaryColor),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
