import 'package:spatime_cashier/core/utils/display_format.dart';
import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final VoidCallback? onTap;
  final TextOverflow? overflow;

  const CustomText(
    this.text, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.onTap,
    this.overflow,
  });

  const CustomText.label({
    super.key,
    required String title,
    TextStyle? textStyle,
    this.textAlign,
    this.maxLines,
    this.onTap,
    this.overflow,
  })  : text = title,
        style = textStyle;

  @override
  Widget build(BuildContext context) {
    final child = Text(
      toWesternDigits(text),
      style: style,
      textAlign: textAlign,
      maxLines: maxLines,
      // An ellipsis without maxLines would limit the text to one line.
      overflow: overflow ?? (maxLines != null ? TextOverflow.ellipsis : null),
    );

    if (onTap != null) {
      return GestureDetector(onTap: onTap, child: child);
    }

    return child;
  }
}
