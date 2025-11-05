import 'package:accomodation_admin/components/style_and_decorators/custom_colors.dart';
import 'package:accomodation_admin/components/utils/dynamic_colors.dart';
import 'package:flutter/material.dart';


class TextWidget extends StatelessWidget {
  const TextWidget({super.key,this.text,this.style,this.textAlign,this.maxLines,this.overflow,this.textColor});

  final String? text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return Text(text ?? '',textAlign: textAlign, style: style?.copyWith(fontFamily: 'Avenir Next',color: textColor ?? style?.color ?? (context.dynamicColor(light: CustomColor.black, dark: CustomColor.white,)), fontSize: 12),maxLines: maxLines,overflow: overflow,);
  }
}
