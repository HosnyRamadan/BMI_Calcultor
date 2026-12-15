import 'package:flutter/material.dart';

class Calc extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const Calc({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 80,
        color: Color(0xffE83D67),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w600,
              color: Color(0xffFFFFFF),
            ),
          ),
        ),
      ),
    );
  }
}