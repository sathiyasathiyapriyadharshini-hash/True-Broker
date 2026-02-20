import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  int selectedMethod = 0;

  @override
  Widget build(BuildContext context) {
    final primaryPurple = const Color(0xff742B88);
    final lightPurple = const Color(0xffF3E6F7);
    final greenColor = const Color(0xff1E8540);

    return Scaffold(
      backgroundColor: const Color(0xffF7F7FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: const BackButton(color: Colors.black),
        title: Text(
          "Complete Your Purchase",
          style: GoogleFonts.lato(
            color: primaryPurple,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// ORDER SUMMARY
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: lightPurple,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _summaryRow("Package", "Pro Pack"),
                  _summaryRow("Tokens", "1,500"),
                  _summaryRow("Amount", "₹2,000"),
                  _summaryRow("Current Balance", "1,250 tokens"),
                  const Divider(height: 20),
                  _summaryRow(
                    "New Balance After Purchase",
                    "2,750 tokens",
                    isBold: true,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// SELECT PAYMENT METHOD
            Text(
              "Select Payment Method",
              style: GoogleFonts.lato(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 12),

            _paymentTile(
              index: 0,
              title: "Credit / Debit Card",
              subtitle: "Visa, Mastercard, RuPay & more",
              icon: Icons.credit_card,
              primaryColor: primaryPurple,
              lightBg: lightPurple,
            ),

            _paymentTile(
              index: 1,
              title: "Net Banking",
              subtitle: "Pay directly from bank account",
              icon: Icons.account_balance,
              primaryColor: primaryPurple,
              lightBg: lightPurple,
            ),

            _paymentTile(
              index: 2,
              title: "UPI",
              subtitle: "Google Pay, PhonePe, Paytm",
              icon: Icons.phone_android,
              primaryColor: primaryPurple,
              lightBg: lightPurple,
            ),

            _paymentTile(
              index: 3,
              title: "Wallet",
              subtitle: "Paytm, Amazon Pay & others",
              icon: Icons.account_balance_wallet,
              primaryColor: primaryPurple,
              lightBg: lightPurple,
            ),

            const SizedBox(height: 30),

            /// PAY BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {
                  // TODO: Payment logic
                },
                icon: const Icon(Icons.lock),
                label: const Text("Proceed to Pay ₹2,000"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: greenColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  textStyle: GoogleFonts.lato(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// SUMMARY ROW
  Widget _summaryRow(String title, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.lato(
              fontSize: 14,
              fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: GoogleFonts.lato(
              fontSize: 14,
              fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  /// PAYMENT TILE
  Widget _paymentTile({
    required int index,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color primaryColor,
    required Color lightBg,
  }) {
    final isSelected = selectedMethod == index;

    return GestureDetector(
      onTap: () {
        setState(() => selectedMethod = index);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected ? lightBg : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? primaryColor : Colors.grey.shade300,
            width: 1.2,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: primaryColor),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.lato(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: GoogleFonts.lato(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle, color: primaryColor),
          ],
        ),
      ),
    );
  }
}
