import 'package:flutter/material.dart';
import 'result_screen.dart';
import 'widgets/calc.dart';
import 'widgets/card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isMale = true;
  double height = 150;
  int weight = 60;
  int age = 26;

 
  double calculateBmi() {
    double heightInMeter = height / 100;
    return weight / (heightInMeter * heightInMeter);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1D2136),
      appBar: AppBar(
        backgroundColor: Color(0xff23273F),
   
        title: Center(
          child: Text(
            "BMI Calculator",
            style: TextStyle(
              color: Color(0xffFFFFFF),
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomCard(
                            title: "Male",
                            icon: Icons.male,
                            isSelected: isMale,
                            onTap: () {
                              isMale = true;
                              setState(() {});
                            },
                          ),
                        ),
                        SizedBox(width: 15),
                        Expanded(
                          child: CustomCard(
                            title: "Female",
                            icon: Icons.female,
                            isSelected: !isMale,
                            onTap: () {
                              isMale = false;
                              setState(() {});
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 15),

                  /* 2  Height Card  */
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Color(0xff333244),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Height",
                            style: TextStyle(
                              color: Color(0xff8D8E98),
                              fontSize: 20,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(
                                "${height.round()}",
                                style: TextStyle(
                                  color: Color(0xffFFFFFF),
                                  fontSize: 40,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                "cm",
                                style: TextStyle(
                                  color: Color(0xffFFFFFF),
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                          Slider(
                            value: height,
                            min: 100,
                            max: 220,
                            activeColor: Color(0xffE83D67),
                            inactiveColor: Color(0xffFFFFFF),
                            thumbColor: Color(0xffE83D67),
                            onChanged: (value) {
                              height = value;
                              setState(() {});
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 15),

                  /* 3  Weight & Age Row  */
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomCard(
                            title: "Weight",
                            value: weight,
                            onMinus: () {
                              if (weight > 1) {
                                weight--;
                                setState(() {});
                              }
                            },
                            onPlus: () {
                              weight++;
                              setState(() {});
                            },
                          ),
                        ),
                        SizedBox(width: 15),
                        Expanded(
                          child: CustomCard(
                            title: "Age",
                            value: age,
                            onMinus: () {
                              if (age > 1) {
                                age--;
                                setState(() {});
                              }
                            },
                            onPlus: () {
                              age++;
                              setState(() {});
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          /* 4  Calculate Button  */
          Calc(
            title: "Calculate",
            onTap: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => ResultScreen(bmi: calculateBmi()),
              ),
            ),
          ),
        ],
      ),
    );
  }
}