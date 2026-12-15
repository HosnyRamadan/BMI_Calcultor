import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  final String title;
  final IconData? icon; // للـ Male و Female
  final int? value; // للـ Weight و Age
  final bool isSelected;
  final VoidCallback? onTap; // للـ Male و Female
  final VoidCallback? onMinus; // للـ Weight و Age
  final VoidCallback? onPlus; // للـ Weight و Age

  const CustomCard({
    super.key,
    required this.title,
    this.icon,
    this.value,
    this.isSelected = false,
    this.onTap,
    this.onMinus,
    this.onPlus,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: isSelected ? Color(0xff4A4963) : Color(0xff333244),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /* Icon (Male / Female) */
            if (icon != null) Icon(icon, size: 110, color: Color(0xffFFFFFF)),

            /* Title */
            Text(
              title,
              style: TextStyle(color: Color(0xff8D8E98), fontSize: 20),
            ),

            /* Value + Buttons (Weight / Age) */
            if (value != null) ...[
              Text(
                "$value",
                style: TextStyle(
                  color: Color(0xffFFFFFF),
                  fontSize: 40,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InkWell(
                    onTap: onMinus,
                    child: CircleAvatar(
                      radius: 20,
                      backgroundColor: Color(0xff8D8E98),
                      child: Icon(Icons.remove, color: Color(0xffFFFFFF)),
                    ),
                  ),
                  InkWell(
                    onTap: onPlus,
                    child: CircleAvatar(
                      radius: 20,
                      backgroundColor: Color(0xff8D8E98),
                      child: Icon(Icons.add, color: Color(0xffFFFFFF)),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}