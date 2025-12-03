import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class privacypolicy extends StatefulWidget {
  const privacypolicy({super.key});

  @override
  State<privacypolicy> createState() => _privacypolicyState();
}

class _privacypolicyState extends State<privacypolicy> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('T&Cs Privacy policy',
          style: GoogleFonts.lato(fontSize: 20,color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Color(0xff742B88),
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back,color: Colors.white,),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.3),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Center(
            child: Text(
              'T&Cs Privacy policy',
              style: GoogleFonts.lato(
                fontSize: 16,
                color: Colors.black,
              ),
            ),
            ),
          ],
        ),
      ),
    );
  }
}