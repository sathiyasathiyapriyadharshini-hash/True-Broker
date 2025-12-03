import 'package:flutter/material.dart';

class ProfileEdit extends StatefulWidget {
  const ProfileEdit({super.key});

  @override
  State<ProfileEdit> createState() => _ProfileEditState();
}

class _ProfileEditState extends State<ProfileEdit> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: const Color(0xFF102654),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Account Settings",
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// TITLE
            const Text(
              "Profile Information",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 15),

            /// CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                children: [

                  /// PROFILE IMAGE
                  CircleAvatar(
                    radius: 55,
                    backgroundColor: Colors.red,
                    child: const CircleAvatar(
                      radius: 52,
                      backgroundImage: AssetImage("assets/images/profile.jpg"), // replace your image
                    ),
                  ),

                  const SizedBox(height: 10),

                  /// Change Photo Link
                  GestureDetector(
                    onTap: () {},
                    child: const Text(
                      "Change Photo",
                      style: TextStyle(
                        color: Colors.blue,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  /// Header + Edit Button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        "Basic Details",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      Icon(Icons.edit, color: Colors.green),
                    ],
                  ),

                  const SizedBox(height: 15),

                  /// DETAILS LIST
                  buildRow("Name", "Harish"),
                  buildRow("Mail Id", "hariharansgs@app.in"),
                  buildRow("Mobile Number", "+91 98765 43210"),
                  buildRow("Address", "Coimbatore"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// FUNCTION TO REUSE ROW DESIGN
  static Widget buildRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(title, style: const TextStyle(color: Colors.black54)),
          ),
          Expanded(
            flex: 5,
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}