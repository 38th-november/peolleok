import 'package:flutter/material.dart';

class StyledText extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color color;
  final bool isItalic;
  final bool isFontStyleDNF;

  const StyledText(
    this.text, {
    this.fontSize = 25,
    this.color = Colors.white,
    this.isItalic = false,
    this.isFontStyleDNF = true,
    super.key,
  });

  @override
  Widget build(context) {
    return Text(
      // key: super.key;
      text,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontStyle: isItalic ? FontStyle.italic : FontStyle.normal,
        fontFamily: isFontStyleDNF ? 'DNFBitBitv2' : 'Galmuri14',
      ),
    );
  }
}
