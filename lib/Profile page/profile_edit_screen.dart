import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileScreen extends StatefulWidget {

  final String name;
  final Map<String, String> personalInfo;

  // UPDATED: accept BOTH file and default asset
  final File? profileFile;
  final ImageProvider defaultImage;

  const EditProfileScreen({
    super.key,
    required this.name,
    required this.personalInfo,
    required this.profileFile,
    required this.defaultImage,
  });

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {

  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController locationController;

  File? selectedImage;
  final ImagePicker picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.name);
    emailController = TextEditingController(text: widget.personalInfo["Email"]);
    phoneController = TextEditingController(text: widget.personalInfo["Phone"]);
    locationController = TextEditingController(text: widget.personalInfo["Location"]);

    // ✅ initialize with profile image if exists
    selectedImage = widget.profileFile;
  }

  Future<void> pickImage() async {
    final XFile? file = await picker.pickImage(source: ImageSource.gallery);
    if (file != null) {
      setState(() {
        selectedImage = File(file.path);
      });
    }
  }

  void saveProfile() {
    Navigator.pop(context, {
      "name": nameController.text,
      "Email": emailController.text,
      "Phone": phoneController.text,
      "Location": locationController.text,
      // ✅ fallback if user didn't change image
      "image": selectedImage ?? widget.profileFile, 
    });
  }

  @override
  Widget build(BuildContext context) {

    final primaryColor = Theme.of(context).primaryColor;

    return Scaffold(
      appBar: AppBar(
  backgroundColor: primaryColor,
  leading: IconButton(
    icon: const Icon(Icons.arrow_back, color: Colors.white),
    onPressed: () => Navigator.pop(context),
  ),
  title: const Text(
    "Edit Profile",
    style: TextStyle(color: Colors.white),
  ),
  centerTitle: true,
  elevation: 2,
),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // PROFILE IMAGE WITH FIXED DISPLAY
            GestureDetector(
              onTap: pickImage,
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.grey.shade300,
                    backgroundImage: selectedImage != null
                        ? FileImage(selectedImage!)
                        : widget.profileFile != null
                            ? FileImage(widget.profileFile!)
                            : widget.defaultImage, // ✅ fallback default asset
                  ),

                  Container(
                    height: 36,
                    width: 36,
                    decoration: BoxDecoration(
                      color: primaryColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: const Icon(Icons.edit, color: Colors.white, size: 18),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            _buildField("Name", nameController),
            _buildField("Email", emailController),
            _buildField("Phone", phoneController),
            _buildField("Location", locationController),

            const SizedBox(height: 30),

            // CANCEL & SAVE BUTTONS
            Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    // CANCEL TEXT BUTTON
    TextButton(
      onPressed: () => Navigator.pop(context),
      child: const Text(
        "Cancel",
        style: TextStyle(
          color: Colors.purple,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),

    const SizedBox(width: 20),

    // SAVE PILL BUTTON
    ElevatedButton(
      onPressed: saveProfile,
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 28,
          vertical: 10,
        ),
        elevation: 3,
      ),
      child: const Text(
        "Save",
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    ),
  ],
),

          ],
        ),
      ),
    );
  }

  Widget _buildField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: GoogleFonts.lato(),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }
}
