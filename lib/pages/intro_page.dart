import 'package:flutter/material.dart';
import 'package:sneaker_shop/pages/home_page.dart';
class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[500],
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [


              //logo
          
              Padding(
                padding: const EdgeInsets.only(left: 30.0),
                child: Image.asset(
                  'lib/img_sne/logo.png',
                  height: 240,
                  color: Colors.white,
                ),
              ),
          
              const SizedBox(height: 48),
              
              
              //title
              const Text(
                'Wellcome',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 30,
                  color: Colors.white,
                ),
              ),
          
              //const SizedBox(height: 24),
              
              
              //sub titil
               const Text(
                'Brand new watch made with premium quality and features',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              
              
              //start now button
              const SizedBox(height: 48),
              GestureDetector(
                onTap: () => Navigator.push(
                  context, 
                  MaterialPageRoute(
                    builder: (context) => HomePage(),
                  )
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.all(25),
                  child: const Center(
                    child: const Text(
                      'Shop Now',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        ),
                      ),
                  ),
                  ),
              ),
          
            ],
          ),
        ),
      ),
    );
  }
}