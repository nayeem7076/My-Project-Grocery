import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:grocery/pages/home_page.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                left: 80,
                right: 80,
                bottom: 40,
                top: 40,
              ),
              child: Image.asset(
                'lib/images/grocery.jpeg',
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Text(
                'We deliver groceries at your doorstep',
                textAlign: TextAlign.center,
                style: GoogleFonts.notoSerif(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Text(
              'Fresh items everyday',
              style: TextStyle(fontSize: 18, color: Colors.grey[600]),
            ),

            const SizedBox(height: 60),

             GestureDetector(
                onTap: () => Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (context) => HomePage()),
  ),
               child: Container(
                  decoration: BoxDecoration(
                    color: Colors.deepPurple,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 18,
                  ),
                  child: const Text(
                    "Get Started",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                ),
             ),
              

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
 
