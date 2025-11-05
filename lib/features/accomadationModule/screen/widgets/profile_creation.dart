
// import 'dart:ui';

// import 'package:accomodation_admin/components/style_and_decorators/custom_colors.dart';
// import 'package:accomodation_admin/components/utils/dynamic_colors.dart';
// import 'package:accomodation_admin/components/utils/text_widgets.dart';
// import 'package:accomodation_admin/features/accomadationModule/screen/widgets/indian_form.dart';
// import 'package:accomodation_admin/features/counterUser/responsive.dart';
// import 'package:accomodation_admin/widgets/common_textfield.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get_core/get_core.dart';
// import 'package:get/get_navigation/src/extension_navigation.dart';

// class ProfileCreation extends StatelessWidget {
//   ProfileCreation({
//     super.key,
//   });

//   TextEditingController nameController = TextEditingController();
//   TextEditingController phoneNoController = TextEditingController();
//   TextEditingController emailController = TextEditingController();
//   TextEditingController dobController = TextEditingController();
//   TextEditingController idProofController = TextEditingController();
//   TextEditingController pinCodeController = TextEditingController();
//   TextEditingController addressLineController = TextEditingController();
//   String? nationality;
//   String? state;
//   String? city;
//   String? dob;
//   String? imgPath;


//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       // decoration: BoxDecoration(
//       //   image: DecorationImage(image: AssetImage("assets/png/logo.png"))
//       // ),
//       width: Responsive2.responsiveValue(context, mobile: Get.width*0.9, laptop: 600, tablet: Get.width*0.9),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("Create Profile",
//           style: TextStyle(
//                       fontSize: Responsive2.responsiveValue(
//                         context,
//                         mobile: 13,
//                         tablet: 13,
//                         laptop: 17,
//                       ),
//                       fontWeight: Responsive2.responsiveValue(
//                         context,
//                         mobile: FontWeight.w400,
//                         tablet: FontWeight.w400,
//                         laptop: FontWeight.w600,
//                       ),
//                       color: CustomColor.black
//                     ),
//           ),
//           SizedBox(height: Responsive2.responsiveValue(
//                         context,
//                         mobile: 4,
//                         tablet: 5,
//                         laptop: 7,
//                       )),
//                       Text("Create a customer profile and complete the registration process.",
//           style: TextStyle(
//                       fontSize: Responsive2.responsiveValue(
//                         context,
//                         mobile: 9,
//                         tablet: 10,
//                         laptop: 13,
//                       ),
//                       fontWeight: Responsive2.responsiveValue(
//                         context,
//                         mobile: FontWeight.w300,
//                         tablet: FontWeight.w300,
//                         laptop: FontWeight.w300,
//                       ),
//                       color: const Color.fromARGB(255, 122, 120, 120)
//                     ),
//           ),
//           SizedBox(
//             height: Responsive2.responsiveValue(
//                         context,
//                         mobile: 12,
//                         tablet: 14,
//                         laptop: 25,
//                       ),
//           ),
//           SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 TextContainersFields(
//               hint: "Enter your name",
//               title: "Name",
//               nameController: nameController),
//             SizedBox(
//               height: Responsive2.responsiveValue(
//                           context,
//                           mobile: 10,
//                           tablet: 12,
//                           laptop: 18,
//                         ),
//             ),
//             const HeadderCommon(name: 'Gender',),
//             Row(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       children: [
//                         genderOption('Male', "Male", context),
//                         const SizedBox(width: 16),
//                         genderOption('Female', "Male", context),
//                         const SizedBox(width: 16),
//                         genderOption('Other', "Male", context),
//                       ],
//                   ),
//                   SizedBox(
//               height: Responsive2.responsiveValue(
//                           context,
//                           mobile: 10,
//                           tablet: 12,
//                           laptop: 18,
//                         ),
//             ),
//                    TextContainersFields(
//                 hint: "DD-MM-YYYY",
//                 title: "Date of Birth",
//                 isReadOnly: true,
//                 onTap: () async{
//                 DateTime? pickedDate = await showDatePicker(
//                         context: context,
//                         initialDate: DateTime(2000),
//                         firstDate: DateTime(1900),
//                         lastDate: DateTime.now(),
//                       );
//               },
//                 nameController: dobController),  
//               SizedBox(
//               height: Responsive2.responsiveValue(
//                           context,
//                           mobile: 10,
//                           tablet: 12,
//                           laptop: 18,
//                         ),
//             ),
//             TextContainersFields(
//               hint: "Enter your phone",
//               title: "Phone No",
//               nameController: emailController),
//               SizedBox(
//               height: Responsive2.responsiveValue(
//                           context,
//                           mobile: 10,
//                           tablet: 12,
//                           laptop: 18,
//                         ),
//             ),
//               TextContainersFields(
//               hint: "Enter your Email",
//               title: "Email",
//               nameController: emailController),
//               SizedBox(
//               height: Responsive2.responsiveValue(
//                           context,
//                           mobile: 10,
//                           tablet: 12,
//                           laptop: 18,
//                         ),
//             ),
//             TextContainersFields(
//               hint: "Enter your Adhar number",
//               title: "Adhar Number",
//               nameController: addressLineController),
//               SizedBox(
//               height: Responsive2.responsiveValue(
//                           context,
//                           mobile: 10,
//                           tablet: 12,
//                           laptop: 18,
//                         ),
//             ),
//             Row(
//               children: [
//                 const Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       HeadderCommon(name: 'Nationality',),
//                                 CommonDropdown(value: 'India', items: ["India", "Nepal", "Germany"], onChanged: '',),
//                     ],
//                   ),
//                 ),
//                 SizedBox(width: Responsive2.responsiveValue(context, mobile: 4, laptop: 12, tablet: 5),),
//                 const Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       HeadderCommon(name: 'State',),
//                                 CommonDropdown(value: 'Kerala', items: ["Kerala", "Tamil Nadu", "Karnataka"], onChanged: '',),
//                     ],
//                   ),
//                 )
//               ],
//             ),
//             SizedBox(
//               height: Responsive2.responsiveValue(
//                           context,
//                           mobile: 10,
//                           tablet: 12,
//                           laptop: 18,
//                         ),
//             ),
//               Row(
//                 children: [
//                   const Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       HeadderCommon(name: 'City',),
//                                 CommonDropdown(value: 'Kerala', items: ["Kerala", "Tamil Nadu", "Karnataka"], onChanged: '',),
//                     ],
//                   ),
//                 ),  SizedBox(width: Responsive2.responsiveValue(context, mobile: 4, laptop: 12, tablet: 5),),
//                   Expanded(
//                     child: TextContainersFields(
//                     hint: "Enter pin code",
//                     title: "Pincode",
//                     nameController: pinCodeController),
//                   ), 
//                 ],
//               ),
//             SizedBox(
//               height: Responsive2.responsiveValue(
//                           context,
//                           mobile: 10,
//                           tablet: 12,
//                           laptop: 18,
//                         ),
//             ),
//               TextContainersFields(
//               hint: "Enter your address line",
//               title: "Address Line",
//               nameController: addressLineController),
//                SizedBox(
//               height: Responsive2.responsiveValue(
//                           context,
//                           mobile: 12,
//                           tablet: 12,
//                           laptop: 20,
//                         ),
//             ),
//             CommonButton(buttoncolor: context.dynamicColor(
//                                 light:
//                     CustomColor.butoonBlue,
//                                 dark:CustomColor.butoonBlue), onTap: () {
//                       // if (_createRoomFormKey.currentState!.validate()) {
//                       //   controller.createPartyRoom();
//                       // }
//                      }, height: Responsive2.responsiveValue(context, mobile: 40, laptop: 50, tablet: 40), width: double.maxFinite, child: TextWidget(
//                           text: "Create",
//                           style: TextStyle(
//                   fontSize: Responsive2.responsiveValue(context, mobile: 16, laptop: 22, tablet: 16), fontWeight: FontWeight.w600),
//                           textColor: context.dynamicColor(
//                                 light: CustomColor.white,
//                                 dark: CustomColor.white,
//                           ),
//                         ),)
//               ],
//             ),
//           )  
//             ],
//       ),
//     );
//   }
// }