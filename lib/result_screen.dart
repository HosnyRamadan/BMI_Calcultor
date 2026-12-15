import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'widgets/calc.dart';

class ResultScreen extends StatelessWidget {
  final double bmi;
  const ResultScreen({super.key, required this.bmi});

  /* BMI Status */
  String getStatus() {
    if (bmi < 18.5) {
      return "Underweight";
    } else if (bmi < 25) {
      return "Normal";
    } else if (bmi < 30) {
      return "Overweight";
    } else {
      return "Obese";
    }
  }

  String getMessage() {
    if (bmi < 18.5) {
      return "You Have a Lower Than Normal Body Weight, Try To Eat More.";
    } else if (bmi < 25) {
      return "You Have a Normal Body Weight, Good Job.";
    } else if (bmi < 30) {
      return "You Have a Higher Than Normal Body Weight, Try To Exercise More.";
    } else {
      return "You Have an Obese Body Weight, Please Consult a Doctor.";
    }
  }

  Color getColor() {
    if (bmi < 18.5) {
      return Color(0xffF5A623);
    } else if (bmi < 25) {
      return Color(0xff24D876);
    } else if (bmi < 30) {
      return Color(0xffF5A623);
    } else {
      return Color(0xffE83D67);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1D2136),
      appBar: AppBar(
        backgroundColor: Color(0xff23273F),
        centerTitle: true,
        title: Text(
          "BMI Calculator",
          style: TextStyle(
            color: Color(0xffFFFFFF),
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Your Result",
                    style: TextStyle(
                      color: Color(0xffFFFFFF),
                      fontSize: 40,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 20),

                  /* Result Card  */
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Color(0xff333244),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            getStatus(),
                            style: TextStyle(
                              color: getColor(),
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            bmi.toStringAsFixed(1),
                            style: TextStyle(
                              color: Color(0xffFFFFFF),
                              fontSize: 80,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            getMessage(),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0xff8D8E98),
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          /* Re-Calculate Button  */
          Calc(
            title: "Re - Calculate",
            onTap: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen()),
            ),
          ),
        ],
      ),
    );
  }
}