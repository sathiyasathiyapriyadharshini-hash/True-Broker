import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../home screen/home page.dart';
import 'purchase success.dart';

class CreditCoinPlansPage extends StatefulWidget {
  const CreditCoinPlansPage({Key? key}) : super(key: key);

  @override
  State<CreditCoinPlansPage> createState() => _CreditCoinPlansPageState();
}

class _CreditCoinPlansPageState extends State<CreditCoinPlansPage> {
  int creditBalance = 2048;
  bool showConfirmation = false;
  String selectedPackage = "";
  String selectedCoin = "";
  String selectedPrice = "";

  void _showPurchaseConfirmation(String package, String coin, String price) {
    setState(() {
      selectedPackage = package;
      selectedCoin = coin;
      selectedPrice = price;
      showConfirmation = true;
    });
  }

  void _hidePurchaseConfirmation() {
    setState(() => showConfirmation = false);
  }

  void _confirmPurchase() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const PurchaseSuccessScreen()),
    );
  }

  // --------------------------------------------------------------
  //  THEME-AWARE TEXT BUILDER
  // --------------------------------------------------------------
  TextStyle _textStyle({
    required double fontSize,
    FontWeight? fontWeight,
    Color? color,
  }) {
    final theme = Theme.of(context);
    final baseColor = color ?? theme.textTheme.bodyLarge?.color ?? Colors.black;
    return GoogleFonts.lato(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: baseColor,
    );
  }

  // --------------------------------------------------------------
  //  DETAIL ROW (now uses theme text color)
  // --------------------------------------------------------------
  Widget _buildDetailRow(String title, String value) {
    final theme = Theme.of(context);
    final titleColor = theme.brightness == Brightness.dark
        ? Colors.white
        : Colors.black;
    final valueColor = theme.brightness == Brightness.dark
        ? Colors.white70
        : Colors.black87;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 70,
          child: Text(
            title,
            style: GoogleFonts.lato(
              fontSize: 16,
              color: titleColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Text(
            ":",
            style: TextStyle(
              fontSize: 16,
              color: titleColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: GoogleFonts.lato(fontSize: 16, color: valueColor),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryPurple = theme.primaryColor;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: primaryPurple,
        elevation: 0,
        title: Text(
          "Credit Coin Plans",
          style: GoogleFonts.lato(
            fontSize: screenWidth * 0.050,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const Homescreen()),
          ),
        ),
        titleSpacing: 0,
      ),
      bottomNavigationBar: const SizedBox.shrink(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Get more coins for\npremium features',
                              style: _textStyle(
                                fontSize: 18,
                                color: Colors.black,
                              ),
                            ),
                            Image.asset(
                              'assets/gif/business.gif',
                              height: 52,
                              width: 52,
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          height: 84,
                          decoration: BoxDecoration(
                            color: primaryPurple,
                            borderRadius:
                            const BorderRadius.all(Radius.circular(20)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Your Current Balance',
                                    style: GoogleFonts.lato(color: Colors.white),
                                  ),
                                  Text(
                                    '$creditBalance Credit Coins',
                                    style: GoogleFonts.lato(
                                      fontSize: 18,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                height: 40,
                                width: 40,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(20),
                                    child: Image.asset(
                                      'assets/gif/coin.gif',
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 6),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Coin packages',
                            style: GoogleFonts.lato(
                              fontSize: 16,
                              color: primaryPurple,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),


                        _buildPlanCard("Starter Pack", "250 Credit Coins", "₹ 1,000"),
                        _buildPlanCard("Plan 2000", "1000 Credit Coins", "₹ 2,000"),
                        _buildPlanCard("Mega Pack", "2500 Credit Coins", "₹ 3,000"),

                        const SizedBox(height: 16),
                        Center(
                          child: RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              style: GoogleFonts.lato(
                                fontSize: 14,
                                color: primaryPurple,
                                fontWeight: FontWeight.w500,
                              ),
                              
                              children: const [
                                TextSpan(
                                  text: "Coins never expire. ",
                                  style: TextStyle(color: Colors.black),
                                ),
                                TextSpan(
                                  text: " Learn how to use your coins",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 120),
                        SizedBox(height: showConfirmation ? 200 : 0),
                      ],
                    ),
                  ),
                ),
                if (showConfirmation) _buildPurchaseConfirmation(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanCard(String package, String coins, String price) {
    final theme = Theme.of(context);
    final textColor = theme.textTheme.bodyLarge?.color ?? Colors.black;

    return Stack(
      children: [
        Card(
          color: theme.cardColor,
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: Colors.grey.shade400, width: 1),
          ),
          margin: const EdgeInsets.symmetric(vertical: 16, horizontal: 1),
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  package,
                  style: const TextStyle(
                    color: Color(0xff1E8540),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  price,
                  style: const TextStyle(
                    color: Color(0xff742B88),
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  coins,
                  style: const TextStyle(
                    color: Color(0xffE67E22),
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 12),


                if (package == "Starter Pack") ...[
                  _buildSentence("Great For Trying Out Features"),
                  _buildSentence("No Expiration"),
                ],
                if (package == "Plan 2000") ...[
                  _buildSentence("Most Popular Choice"),
                  _buildSentence("No Expiration"),
                  _buildSentence("40% more coins than Starter"),
                  _buildSentence("Bonus: 50 extra coins"),
                ],
                if (package == "Mega Pack") ...[
                  _buildSentence("Best For Power Users"),
                  _buildSentence("No Expiration"),
                  _buildSentence("40% more coins than Starter"),
                  _buildSentence("Bonus: 200 extra coins"),
                  _buildSentence("100% more coins than Starter"),
                ],

                const SizedBox(height: 12),
                Center(
                  child: SizedBox(
                    width: 148,
                    child: GestureDetector(
                      onTap: () => _showPurchaseConfirmation(package, coins, price),
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xff742B88),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        alignment: Alignment.center,
                        child: Text(
                          'Purchase',
                          style: GoogleFonts.lato(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),


        if (package == "Plan 2000")
          Positioned(
            top: 8,
            right: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xff1E8540),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                "Best Value",
                style: GoogleFonts.lato(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        if (package == "Plan 2000")
          Positioned(
            top: 60,
            right: 20,
            child: Image.asset('assets/gif/bigsale.gif', height: 77, width: 80),
          ),
      ],
    );
  }

  // --------------------------------------------------------------
  //  SENTENCE ROW (uses theme text color)
  // --------------------------------------------------------------
  Widget _buildSentence(String text) {
    final theme = Theme.of(context);
    final textColor = theme.textTheme.bodyLarge?.color ?? Colors.black87;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Image.asset('assets/icons/tickcoin.png',
              height: 16, width: 16, fit: BoxFit.contain),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.lato(fontSize: 14, color: textColor),
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------------------
  //  PURCHASE CONFIRMATION (theme-aware)
  // --------------------------------------------------------------
  Widget _buildPurchaseConfirmation() {
    final theme = Theme.of(context);
    final primaryPurple = theme.primaryColor;
    final textColor = theme.textTheme.bodyLarge?.color ?? Colors.black;

    int selectedCoins = 0;
    if (selectedCoin.contains("250")) selectedCoins = 250;
    else if (selectedCoin.contains("1000")) selectedCoins = 1000;
    else if (selectedCoin.contains("2500")) selectedCoins = 2500;

    int newBalance = creditBalance + selectedCoins;

    return Positioned(
      bottom: 120,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: theme.dialogBackgroundColor,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 10,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: Column(
          children: [
            Image.asset('assets/icons/Group.png', height: 76, width: 76),
            const SizedBox(height: 14),
            Text(
              "Confirm Purchase",
              style: GoogleFonts.lato(color: primaryPurple, fontSize: 18),
            ),
            const SizedBox(height: 15),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "You're about to purchase:",
                style: GoogleFonts.lato(color: textColor),
              ),
            ),
            const SizedBox(height: 15),
            _buildDetailRow("Package", selectedPackage),
            const SizedBox(height: 8),
            _buildDetailRow("Coin", selectedCoin),
            const SizedBox(height: 8),
            _buildDetailRow("Price", selectedPrice),

            // NEW BALANCE BOX
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              decoration: BoxDecoration(
                color: theme.brightness == Brightness.dark
                    ? Colors.grey[800]
                    : Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: 
              RichText(
  textAlign: TextAlign.center,
  text: TextSpan(
    style: GoogleFonts.lato(
      fontSize: 14,
      color: textColor,
      fontWeight: FontWeight.w500,
    ),
    children: [
      const TextSpan(
        text: "Your new token balance will be: ",
      ),
      TextSpan(
        text: "$newBalance",
        style: GoogleFonts.lato(
          fontSize: 16,
          color: textColor,
          fontWeight: FontWeight.w900,   // ← ONLY THIS VALUE IS BOLD
        ),
      ),
    ],
  ),
)

            ),

            const SizedBox(height: 25),
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff1E8540),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                    onPressed: _confirmPurchase,
                    child: Text(
                      "Confirm Purchase",
                      style: GoogleFonts.lato(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                    onPressed: _hidePurchaseConfirmation,
                    child: Text(
                      "Cancel",
                      style: GoogleFonts.lato(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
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
}