import 'package:accomodation_admin/components/style_and_decorators/custom_colors.dart';
import 'package:accomodation_admin/features/accomadationModule/controller/accomadation_controller.dart';
import 'package:accomodation_admin/features/accomadationModule/screen/widgets/c_form.dart';
import 'package:accomodation_admin/features/accomadationModule/screen/widgets/indian_form.dart';
import 'package:accomodation_admin/features/counterUser/responsive.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class AccomodationHome extends StatelessWidget {
  AccomodationHome({super.key});

  final AccomadationController controller = Get.put(AccomadationController());

  List<Widget> sections = [
    const SizedBox(),
    IndianFormSection(),
    CFormSection(),
    const SizedBox() 
  ];
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final double maxWidth = constraints.maxWidth;

          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/bg.png"),
                fit: BoxFit.cover,
              ),
            ),

            // ✅ Use Column for sticky + scroll
            child: Column(
              children: [
                SizedBox(
                  height: Responsive2.responsiveValue(
                    context,
                    mobile: 12,
                    laptop: 24,
                    tablet: 16,
                  ),
                ),

                // ✅ Sticky Header Section
                Container(
                  width: Responsive2.responsiveValue(
                    context,
                    mobile: maxWidth,
                    tablet: maxWidth,
                    laptop: maxWidth * 0.95,
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: Responsive2.isLaptop(context) ? 16 : 10,
                  ),
                  decoration: const BoxDecoration(
                    color: CustomColor.white,
                  ),
                  child: Obx(
                    () => Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        CustomOptionsButton(
                          icon: "assets/icons/dashboard.png",
                          isSelected: controller.selectedIndex.value == 1,
                          label: "Dashboard",
                          onTap: () => controller.selectedIndex.value = 1,
                        ),
                        CustomOptionsButton(
                          icon: "assets/icons/registericon.png",
                          isSelected: controller.selectedIndex.value == 2,
                          label: "Indians",
                          onTap: () => controller.selectedIndex.value = 2,
                        ),
                        CustomOptionsButton(
                          icon: "assets/icons/profileformreg.png",
                          isSelected: controller.selectedIndex.value == 3,
                          label: "Foreigners",
                          onTap: () => controller.selectedIndex.value = 3,
                        ),
                        CustomOptionsButton(
                          icon: "assets/icons/profileAddIcon.png",
                          isSelected: controller.selectedIndex.value == 4,
                          label: "Both",
                          onTap: () => controller.selectedIndex.value = 4,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 2),

                // ✅ Scrollable body section
                // IndianFormSection()
                Obx(
                  () =>  Expanded(
                    child: Container(
                              width: Responsive2.responsiveValue(
                                context,
                                mobile: maxWidth,
                                tablet: maxWidth,
                                laptop: maxWidth * 0.95,
                              ),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                              ),
                              child: sections[controller.selectedIndex.value-1],
                              ),
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}


class CustomOptionsButton extends StatelessWidget {
  final String icon;
  final String label;
  final VoidCallback onTap;
  final bool isSelected;
  const CustomOptionsButton({
    super.key, required this.icon, required this.label, required this.onTap, required this.isSelected
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: Responsive2.responsiveValue(context, mobile: 70, laptop: 140, tablet: 80),
        decoration: BoxDecoration(border: Border(bottom: BorderSide(width: 3, color: isSelected? const Color.fromARGB(255, 17, 32, 166) : CustomColor.white))),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(width: Responsive2.responsiveValue(context, mobile: 5, laptop: 10, tablet: 6)),
            Image.asset(
              icon,
              height: Responsive2.responsiveValue(
                context,
                mobile: 22,
                tablet: 26,
                laptop: 35,
              ),
              color: isSelected? const Color.fromARGB(255, 17, 32, 166) : Colors.blueGrey,
            ),
            SizedBox(
              width: Responsive2.isLaptop(context)
                  ? 5
                  : 2,
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: Responsive2.responsiveValue(
                  context,
                  mobile: 13,
                  tablet: 13,
                  laptop: 13,
                ),
                fontWeight: Responsive2.responsiveValue(
                  context,
                  mobile: FontWeight.w400,
                  tablet: FontWeight.w400,
                  laptop: FontWeight.w300,
                ),
                color: isSelected? const Color.fromARGB(255, 17, 32, 166) : CustomColor.black
              ),
            ),
            SizedBox(width: Responsive2.responsiveValue(context, mobile: 5, laptop: 10, tablet: 6)),
          ],
        ),
      ),
    );
  }
}

