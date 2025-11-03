import 'package:farm_app/home_page.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image(image: AssetImage("lib/assets/images/farmBg.png")),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              decoration: BoxDecoration(
                color: Color.fromRGBO(255, 255, 255, 1),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32),
                  topRight: Radius.circular(32),
                ),
              ),
              padding: EdgeInsets.all(32),
              child: Column(
                spacing: 42,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Column(
                    spacing: 10,
                    children: [
                      Text(
                        "Çiftliğime Hoşgeldiniz",
                        style: TextStyle(
                          color: Color.fromRGBO(0, 0, 143, 1),
                          fontWeight: FontWeight.w700,
                          fontSize: 28,
                          height: 1,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        "Çiftliğinize devam etmek için\nlütfen giriş yapa basınız!",
                        style: TextStyle(
                          color: Color.fromRGBO(14, 14, 14, 1),
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                          height: 1.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomePage(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromRGBO(0, 0, 143, 1),
                      foregroundColor: Color.fromRGBO(255, 255, 255, 1),
                      fixedSize: Size.fromHeight(52),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.all(
                          Radius.circular(99),
                        ),
                      ),
                    ),

                    child: Text(
                      "Giriş Yap",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
