import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int egg = 0;
  int chicken = 1;
  int money = 0;

  void harvest() {
    setState(() {
      egg += chicken;
    });
  }

  void sell() {
    setState(() {
      money += 10 * egg;
      egg = 0;
    });
  }

  void buy() {
    setState(() {
      if (money >= 50) {
        chicken++;
        money -= 20;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(64),
        child: Container(
          color: Color.fromRGBO(0, 0, 143, 1),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                "Çiftliğim",
                style: TextStyle(
                  color: Color.fromRGBO(255, 255, 255, 1),
                  fontWeight: FontWeight.w400,
                  fontSize: 24,
                  height: 1,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),

      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 32),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        Image(
                          image: AssetImage("lib/assets/images/egg.png"),
                          height: 175,
                          width: 175,
                        ),
                        Text(
                          "Yumurta: $egg",
                          style: TextStyle(
                            fontWeight: FontWeight.w300,
                            fontSize: 24,
                            height: 1,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Image(
                          image: AssetImage("lib/assets/images/chicken.png"),
                          height: 175,
                          width: 175,
                        ),
                        Text(
                          "Tavuk: $chicken",
                          style: TextStyle(
                            fontWeight: FontWeight.w300,
                            fontSize: 24,
                            height: 1,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                spacing: 16,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Color.fromRGBO(0, 116, 35, 1),
                        width: 2,
                      ),
                      borderRadius: BorderRadius.all(Radius.circular(16)),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 16, horizontal: 64),
                    child: Text(
                      "$money\$",
                      style: TextStyle(
                        color: Color.fromRGBO(0, 116, 35, 1),
                        fontWeight: FontWeight.w400,
                        fontSize: 48,
                        height: 1,
                      ),
                    ),
                  ),
                  Row(
                    spacing: 16,
                    children: [
                      Flexible(
                        flex: 1,
                        child: ElevatedButton(
                          onPressed: harvest,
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
                            "Tavukları Hasat Et",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ),
                      Flexible(
                        flex: 1,
                        child: ElevatedButton(
                          onPressed: buy,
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
                            "Tavuk Satın Al",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: sell,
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
                        "Yumurtaları Sat",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
