import 'package:accomodation_admin/components/style_and_decorators/custom_colors.dart';
import 'package:accomodation_admin/components/utils/dynamic_colors.dart';
import 'package:accomodation_admin/components/utils/text_widgets.dart';
import 'package:accomodation_admin/features/counterUser/responsive.dart';
import 'package:accomodation_admin/widgets/common_textfield.dart';
import 'package:flutter/material.dart';

class StylishUserInfoCard extends StatelessWidget {
  final String name;
  final String age;
  final String phone;
  final String email;
  final String country;

  const StylishUserInfoCard({
    super.key,
    required this.name,
    required this.age,
    required this.phone,
    required this.email,
    required this.country,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.blue.shade50,
            Colors.white,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(9),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Profile Icon
          Container(
            decoration: BoxDecoration(
              color: Colors.blueAccent.withOpacity(0.15),
              borderRadius: BorderRadius.circular(9),
            ),
            padding: const EdgeInsets.all(12),
            child: const Icon(
              Icons.person_rounded,
              color: Colors.blueAccent,
              size: 28,
            ),
          ),

          const SizedBox(width: 12),

          // Text Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name and Age
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      "    - ${age}",
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),

                // Contact Info
                Row(
                  children: [
                    const Icon(Icons.call, size: 14, color: Colors.blueAccent),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        phone,
                        style: TextStyle(
                          color: Colors.grey.shade800,
                          fontSize: 13,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                Row(
                  children: [
                    const Icon(Icons.email_rounded,
                        size: 14, color: Colors.blueAccent),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        email,
                        style: TextStyle(
                          color: Colors.grey.shade800,
                          fontSize: 14,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                Row(
                  children: [
                    const Icon(Icons.location_on_rounded,
                        size: 14, color: Colors.blueAccent),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        country,
                        style: TextStyle(
                          color: Colors.grey.shade800,
                          fontSize: 14,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

//oversers card
class OvercersCard extends StatelessWidget {
  final String name;
  final String age;
  final String passport;
  final String visa;
  final String country;

  const OvercersCard({
    super.key,
    required this.name,
    required this.age,
    required this.passport,
    required this.visa,
    required this.country,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(0),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 224, 236, 246),
        // gradient: LinearGradient(
        //   colors: [
        //     Colors.blue.shade50,
        //     Colors.white,
        //   ],
        //   begin: Alignment.topLeft,
        //   end: Alignment.bottomRight,
        // ),
        borderRadius: BorderRadius.circular(9),
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.blue.withOpacity(0.15),
        //     blurRadius: 10,
        //     offset: const Offset(0, 5),
        //   ),
        // ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Profile Icon
          Container(
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 160, 193, 249).withOpacity(0.15),
              borderRadius: BorderRadius.circular(9),
            ),
            padding: const EdgeInsets.all(12),
            child: const Icon(
              Icons.person_rounded,
              color: Colors.blueAccent,
              size: 28,
            ),
          ),

          const SizedBox(width: 12),

          // Text Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name and Age
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      "    - ${age}",
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),

                Row(
                  children: [
                    const Icon(Icons.location_on_rounded,
                        size: 14, color: Colors.blueAccent),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        country,
                        style: TextStyle(
                          color: Colors.grey.shade800,
                          fontSize: 14,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),

                // Contact Info
                Row(
                  children: [
                    Text(
                        "Passport:",
                        style: TextStyle(
                          color: Colors.grey.shade800,
                          fontSize: 13,
                          fontWeight: FontWeight.w300
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        passport,
                        style: TextStyle(
                          color: Colors.grey.shade800,
                          fontSize: 13,
                          fontWeight: FontWeight.w500
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                Row(
                  children: [
                   Text(
                        "Visa",
                        style: TextStyle(
                          color: Colors.grey.shade800,
                          fontSize: 13,
                          fontWeight: FontWeight.w300
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        visa,
                        style: TextStyle(
                          color: Colors.grey.shade800,
                          fontSize: 14,
                          fontWeight: FontWeight.w500
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                
              ],
            ),
          ),
        ],
      ),
    );
  }
}



class HeadderCommon extends StatelessWidget {
  final String name;
  const HeadderCommon({
    super.key, required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(name,
            style: TextStyle(
                        fontSize: Responsive2.responsiveValue(
                          context,
                          mobile: 9,
                          tablet: 10,
                          laptop: 13,
                        ),
                        fontWeight: Responsive2.responsiveValue(
                          context,
                          mobile: FontWeight.w300,
                          tablet: FontWeight.w300,
                          laptop: FontWeight.w300,
                        ),
                        color: CustomColor.black
                      ),
            ), SizedBox(height: Responsive2.responsiveValue(
                          context,
                          mobile: 3,
                          tablet: 4,
                          laptop: 7,
                        )),
                        
      ],
    );
  }
}


//oversers card


class CommonDropdown extends StatelessWidget {
  final String? value;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  final String hint;

  const CommonDropdown({
    super.key,
    required this.value,
    required this.items,
    required this.onChanged,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        // hintText: hint,
        hint: Align(
          alignment: Alignment.centerLeft,
          child: Text(hint, style: const TextStyle(
          fontSize: 12,
          color: CustomColor.greyTextColor,
          fontWeight: FontWeight.w400,
                  ),),
        ),
        // hintStyle: const TextStyle(
        //   fontSize: 12,
        //   color: CustomColor.black,
        //   fontWeight: FontWeight.w400,
        // ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
            color: CustomColor.butoonBlue,
            width: 1.5,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
            color: CustomColor.dividerColor,
            width: 1.0,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
            color: CustomColor.errorRed,
            width: 1.5,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
            color: CustomColor.errorRed,
            width: 1.5,
          ),
        ),
        errorStyle: const TextStyle(color: CustomColor.errorRed, fontSize: 12),
      ),
      value: value,
      dropdownColor: CustomColor.lightGrey,
      icon: Icon(
        Icons.arrow_drop_down,
        color: context.dynamicColor(
          light: CustomColor.greyBorderColor,
          dark: CustomColor.greyBorderColor,
        ),
      ),
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: context.dynamicColor(
          light: CustomColor.black,
          dark: CustomColor.black,
        ),
      ),
      onChanged: onChanged,
      items: items
          .map(
            (e) => DropdownMenuItem<String>(
              value: e,
              child: TextWidget(
                text: e,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
                textColor: context.dynamicColor(
                  light: CustomColor.black,
                  dark: CustomColor.black,
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class TextContainersFields extends StatelessWidget {
  const TextContainersFields({
    super.key,
    required this.nameController, required this.title, required this.hint, this.isReadOnly, this.onTap
  });

  final TextEditingController nameController;
  final String title;
  final String hint;
  final bool? isReadOnly;
  final void Function()? onTap;


  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
                   Text(title,
    style: TextStyle(
                fontSize: Responsive2.responsiveValue(
                  context,
                  mobile: 9,
                  tablet: 10,
                  laptop: 13,
                ),
                fontWeight: Responsive2.responsiveValue(
                  context,
                  mobile: FontWeight.w300,
                  tablet: FontWeight.w300,
                  laptop: FontWeight.w300,
                ),
                color: CustomColor.black
              ),
    ), SizedBox(height: Responsive2.responsiveValue(
                  context,
                  mobile: 3,
                  tablet: 4,
                  laptop: 7,
                )),
        CommonTextFormField(controller: nameController, hintText: hint, isReadOnly: isReadOnly, onTap: onTap,),
       
                      
      ],
    );
  }
}

  Widget genderOption(String label, String? value, BuildContext context, final ValueChanged<String?> onChanged) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Radio<String>(
          value: label,
          groupValue: value,
          onChanged: onChanged,
        ),
        Text(label, style: TextStyle(
          color: CustomColor.black,
          fontSize: Responsive2.responsiveValue(context, mobile: 12, laptop: 14, tablet: 13),
        fontWeight: Responsive2.responsiveValue(context, mobile: FontWeight.w300, laptop: FontWeight.w400, tablet: FontWeight.w300)),),
      ],
    );
  }

  