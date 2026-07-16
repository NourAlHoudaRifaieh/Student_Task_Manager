import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget{
  final String? title;
  final VoidCallback onPressed;
  final Color? color;
  // final double? borderRadius;
  final TextStyle? textStyle;
  final Color? foregroundColor;
  final Color? backgroundColor;

  const CustomButton({
    super.key,
    required this.title,
    required this.onPressed,
    this.color,
    // this.borderRadius,
    this.textStyle,
    this.backgroundColor,
    this.foregroundColor,
  });

  @override
  Widget build(BuildContext context){
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
      ),
      onPressed: onPressed,
      child: Text(
          title!,
          style: const TextStyle(
              fontSize:12
          )
      ),
    );
  }

}

