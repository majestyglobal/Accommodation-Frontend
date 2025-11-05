
import 'package:accomodation_admin/components/style_and_decorators/custom_colors.dart';
import 'package:flutter/material.dart';

class CommonTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final bool? obsecureText;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final InputBorder? border;
  final String hintText;
  final TextStyle? hintStyle;
  final TextStyle? errorStyle;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? contentPadding;
  final Widget? prefix;
  final InputBorder? errorBorder; 
  final InputBorder? focusBorder;
  final InputBorder? enabledBorder;
  final InputBorder? focusErrorBorder;
  final bool? filled;
  final int? maxLines;
  final Color? fillColor;
  final bool? isReadOnly;
  final void Function()? onTap;

  const CommonTextFormField({
    super.key, required this.controller, this.obsecureText, this.validator, this.border, required this.hintText, this.hintStyle, this.contentPadding, this.prefix, this.errorBorder, this.focusBorder, this.enabledBorder, this.focusErrorBorder, this.onChanged, this.errorStyle, this.textStyle, this.filled, this.maxLines, this.fillColor, this.isReadOnly, this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: onTap,
                readOnly: isReadOnly ?? false,
                controller: controller,
                obscureText: obsecureText?? false,
                validator: validator,
                maxLines: maxLines,
                decoration: InputDecoration(
                  
                  filled: filled?? false,
                  fillColor: fillColor,
                  
                  border: border?? OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  hintText: hintText,
                  contentPadding: contentPadding?? const EdgeInsetsDirectional.only(top: 20, bottom: 13, end: 10),
                  prefix: prefix?? const SizedBox(width: 15),
                  hintStyle: hintStyle?? const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: CustomColor.textFieldHintTextColor
                  ),
                  focusedBorder: focusBorder?? OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                      color: CustomColor.butoonBlue,
                      width: 1.5,
                    ),
                  ),
                  enabledBorder: enabledBorder?? OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                      color: CustomColor.dividerColor,
                      width: 1.0,
                    ),
                  ),
                  errorBorder: errorBorder?? OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                      color: CustomColor.errorRed,
                      width: 1.5,
                    ),
                  ),
                  focusedErrorBorder: focusErrorBorder?? OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                      color: CustomColor.errorRed,
                      width: 1.5,
                    ),
                  ),
                  errorStyle: errorStyle?? const TextStyle(color: CustomColor.errorRed,fontSize: 12),
                //   suffixIcon: IconButton(
                //     icon: Icon(
                //       showChangeConfirmPasswordText.value ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                //       color: StarmanchColors.greyImageColor,
                //     ),
                //     onPressed: () {
                //       showChangeConfirmPasswordText.value = !showChangeConfirmPasswordText.value;
                //     },
                //   ),
                ),
                onChanged: onChanged,
                style: textStyle?? const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                    color: CustomColor.black
                ),
              );
  }
}


//common button
class CommonButton extends StatelessWidget {
  final Color buttoncolor;
  final VoidCallback onTap;
  final double? borderRadious;
  final double? height;
  final double? width;
  final Widget child;
  final EdgeInsetsGeometry? padding;
  const CommonButton({
    super.key, required this.buttoncolor, required this.onTap, required this.height, required this.width, required this.child, this.padding, this.borderRadious
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: AnimatedContainer(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: buttoncolor,
          border: Border.all(style: BorderStyle.none),
          borderRadius: BorderRadius.circular(borderRadious?? 15),
        ),
        duration: const Duration(milliseconds: 300),
        child: Padding(
          padding: padding??const EdgeInsets.all(0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              child,
            ],
          ),
        ),
      ),
    );
  }
}
