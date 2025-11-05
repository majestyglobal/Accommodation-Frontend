import 'dart:io';
import 'dart:typed_data';


import 'package:accomodation_admin/components/custom_widgets/image_picker.dart';
import 'package:accomodation_admin/components/style_and_decorators/custom_colors.dart';
import 'package:accomodation_admin/components/utils/dynamic_colors.dart';
import 'package:accomodation_admin/components/utils/text_widgets.dart';
import 'package:accomodation_admin/features/accomadationModule/controller/indianform_controller.dart';
import 'package:accomodation_admin/features/accomadationModule/screen/widgets/widhets.dart';
import 'package:accomodation_admin/features/counterUser/responsive.dart';
import 'package:accomodation_admin/widgets/common_textfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class IndianFormSection extends StatelessWidget {
  IndianFormSection({super.key});
  final IndianFormController indianFormController =
      Get.put(IndianFormController());
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      return Row(
        children: [
          IndianForm(),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: SizedBox(
              width: 400,
              child: Obx(() {
                final users = indianFormController.regUsersList;
      
                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ✅ User list section
                      ListView.builder(
                        padding: const EdgeInsets.all(0),
                        shrinkWrap: true,
                        physics:
                            const NeverScrollableScrollPhysics(), // important
                        itemCount: users.length,
                        itemBuilder: (context, index) {
                          final user = users[index];
                          return StylishUserInfoCard(
                            name: user.name,
                            phone: user.phone,
                            email: user.email,
                            country: user.country,
                            age: user.dob.toString(),
                          );
                        },
                      ),
      
                      const SizedBox(height: 8),
      
                      if (users.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              TextContainersFields(
                                hint: "visiting purpose",
                                title: "Purpose",
                                isReadOnly: false,
                                nameController:
                                    indianFormController.purposeController,
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextContainersFields(
                                      hint: "DD-MM-YYYY",
                                      title: "Start Date",
                                      isReadOnly: true,
                                      onTap: () async {
                                        DateTime? pickedDate =
                                            await showDatePicker(
                                          context: context,
                                          initialDate: DateTime(2000),
                                          firstDate: DateTime(1900),
                                          lastDate: DateTime.now(),
                                        );
                                        indianFormController
                                                .startDate.value =
                                            pickedDate
                                                .toString()
                                                .substring(0, 10);
                                      },
                                      nameController: TextEditingController(
                                        text: indianFormController
                                            .startDate.value,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: TextContainersFields(
                                      hint: "DD-MM-YYYY",
                                      title: "End Date",
                                      isReadOnly: true,
                                      onTap: () async {
                                        DateTime? pickedDate =
                                            await showDatePicker(
                                          context: context,
                                          initialDate: DateTime(2000),
                                          firstDate: DateTime(1900),
                                          lastDate: DateTime.now(),
                                        );
                                        indianFormController.endDate.value =
                                            pickedDate
                                                .toString()
                                                .substring(0, 10);
                                      },
                                      nameController: TextEditingController(
                                        text: indianFormController
                                            .endDate.value,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 12,
                              ),
                              CommonButton(
                                buttoncolor: context.dynamicColor(
                                    light: CustomColor.butoonBlue,
                                    dark: CustomColor.butoonBlue),
                                onTap: () {
                                  indianFormController.regIndian();
                                },
                                height: Responsive2.responsiveValue(context,
                                    mobile: 40, laptop: 50, tablet: 40),
                                width: 200,
                                child: TextWidget(
                                  text: "Register",
                                  style: TextStyle(
                                      fontSize: Responsive2.responsiveValue(
                                          context,
                                          mobile: 16,
                                          laptop: 22,
                                          tablet: 16),
                                      fontWeight: FontWeight.w600),
                                  textColor: context.dynamicColor(
                                    light: CustomColor.white,
                                    dark: CustomColor.white,
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                    ],
                  ),
                );
              }),
            ),
          )
        ],
      );
    });
  }
}

class IndianForm extends StatelessWidget {
  IndianForm({
    super.key,
  });

  final IndianFormController controller = Get.put(IndianFormController());

  @override
  Widget build(BuildContext context) {
    return Container(
        width: Responsive2.responsiveValue(context,
            mobile: Get.width * 0.9, laptop: 600, tablet: Get.width * 0.9),
        decoration: BoxDecoration(
            border: Border.all(style: BorderStyle.none),
            borderRadius: BorderRadius.circular(7),
            color: const Color.fromARGB(255, 236, 255, 246),
            image: const DecorationImage(
                image: AssetImage("assets/png/logo.png"),
                fit: BoxFit.fill,
                opacity: 0.2)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Obx(
              () => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Register",
                    style: TextStyle(
                        fontSize: Responsive2.responsiveValue(
                          context,
                          mobile: 13,
                          tablet: 13,
                          laptop: 17,
                        ),
                        fontWeight: Responsive2.responsiveValue(
                          context,
                          mobile: FontWeight.w400,
                          tablet: FontWeight.w400,
                          laptop: FontWeight.w600,
                        ),
                        color: CustomColor.black),
                  ),
                  SizedBox(
                      height: Responsive2.responsiveValue(
                    context,
                    mobile: 4,
                    tablet: 5,
                    laptop: 7,
                  )),
                  Text(
                    "Create a customer profile and complete the registration process.",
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
                        color: const Color.fromARGB(255, 122, 120, 120)),
                  ),
                  SizedBox(
                    height: Responsive2.responsiveValue(
                      context,
                      mobile: 12,
                      tablet: 14,
                      laptop: 25,
                    ),
                  ),
                  SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextContainersFields(
                            hint: "Enter your name",
                            title: "Name",
                            nameController: controller.nameController),
                        SizedBox(
                          height: Responsive2.responsiveValue(
                            context,
                            mobile: 10,
                            tablet: 12,
                            laptop: 18,
                          ),
                        ),
                        const HeadderCommon(
                          name: 'Gender',
                        ),
                        Obx(
                          () => Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              genderOption(
                                'Male',
                                controller.gender.value,
                                context,
                                (value) {
                                  controller.gender.value = value;
                                },
                              ),
                              const SizedBox(width: 16),
                              genderOption(
                                'Female',
                                controller.gender.value,
                                context,
                                (value) {
                                  controller.gender.value = value;
                                },
                              ),
                              const SizedBox(width: 16),
                              genderOption(
                                'Other',
                                controller.gender.value,
                                context,
                                (value) {
                                  controller.gender.value = value;
                                },
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: Responsive2.responsiveValue(
                            context,
                            mobile: 10,
                            tablet: 12,
                            laptop: 18,
                          ),
                        ),
                        Obx(
                          () => TextContainersFields(
                              hint: "DD-MM-YYYY",
                              title: "Date of Birth",
                              isReadOnly: true,
                              onTap: () async {
                                DateTime? pickedDate = await showDatePicker(
                                  context: context,
                                  initialDate: DateTime(2000),
                                  firstDate: DateTime(1900),
                                  lastDate: DateTime.now(),
                                );

                                controller.dob.value =
                                    pickedDate.toString().substring(0, 10);
                              },
                              nameController: TextEditingController(
                                  text: controller.dob.value)),
                        ),
                        SizedBox(
                          height: Responsive2.responsiveValue(
                            context,
                            mobile: 10,
                            tablet: 12,
                            laptop: 18,
                          ),
                        ),
                        TextContainersFields(
                            hint: "Enter your phone",
                            title: "Phone No",
                            nameController: controller.phoneNoController),
                        SizedBox(
                          height: Responsive2.responsiveValue(
                            context,
                            mobile: 10,
                            tablet: 12,
                            laptop: 18,
                          ),
                        ),
                        TextContainersFields(
                            hint: "Enter your Email",
                            title: "Email",
                            nameController: controller.emailController),
                        SizedBox(
                          height: Responsive2.responsiveValue(
                            context,
                            mobile: 10,
                            tablet: 12,
                            laptop: 18,
                          ),
                        ),
                        TextContainersFields(
                            hint: "Enter your Adhar number",
                            title: "Adhar Number",
                            nameController: controller.idProofController),
                        SizedBox(
                          height: Responsive2.responsiveValue(
                            context,
                            mobile: 10,
                            tablet: 12,
                            laptop: 18,
                          ),
                        ),
                        const HeadderCommon(name: "Adhar Image"),
                        Obx(
                          () => controller.imgPath.value != null
                              ? Container(
                                  height: Responsive2.responsiveValue(
                                    context,
                                    mobile: 70,
                                    tablet: 85,
                                    laptop: 100,
                                  ),
                                  width: Responsive2.responsiveValue(
                                    context,
                                    mobile: 120,
                                    tablet: 150,
                                    laptop: 200,
                                  ),
                                  decoration: BoxDecoration(
                                      border:
                                          Border.all(style: BorderStyle.none),
                                      borderRadius: BorderRadius.circular(7),
                                      image: DecorationImage(
                                          image: MemoryImage(controller
                                              .imgPath.value! as Uint8List))),
                                )
                              : const SizedBox(),
                        ),
                        CommonButton(
                            buttoncolor: CustomColor.greyTextColor,
                            onTap: () {
                              showImagePickPopup(context, (value) {
                                controller.imgPath.value = value;
                              }, null);
                            },
                            height: 35,
                            width: Responsive2.responsiveValue(
                              context,
                              mobile: 120,
                              tablet: 150,
                              laptop: 200,
                            ),
                            child: const Text("Pick Image")),
                        SizedBox(
                          height: Responsive2.responsiveValue(
                            context,
                            mobile: 10,
                            tablet: 12,
                            laptop: 18,
                          ),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const HeadderCommon(
                                    name: 'Nationality',
                                  ),
                                  CommonDropdown(
                                    value: controller.nationality.value,
                                    items: const ["India", "Nepal", "Germany"],
                                    onChanged: (value) {
                                      controller.nationality.value = value;
                                    },
                                    hint: "Select nationality",
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              width: Responsive2.responsiveValue(context,
                                  mobile: 4, laptop: 12, tablet: 5),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const HeadderCommon(
                                    name: 'State',
                                  ),
                                  CommonDropdown(
                                    value: controller.state.value,
                                    items: const [
                                      "Kerala",
                                      "Tamil Nadu",
                                      "Karnataka"
                                    ],
                                    onChanged: (value) {
                                      controller.state.value = value;
                                    },
                                    hint: "Select state",
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: Responsive2.responsiveValue(
                            context,
                            mobile: 10,
                            tablet: 12,
                            laptop: 18,
                          ),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const HeadderCommon(
                                    name: 'City',
                                  ),
                                  CommonDropdown(
                                    value: controller.city.value,
                                    items: const [
                                      "Cochin",
                                      "Pune",
                                      "Bangalore"
                                    ],
                                    onChanged: (value) {
                                      controller.city.value = value;
                                    },
                                    hint: "Select city",
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              width: Responsive2.responsiveValue(context,
                                  mobile: 4, laptop: 12, tablet: 5),
                            ),
                            Expanded(
                              child: TextContainersFields(
                                  hint: "Enter pin code",
                                  title: "Pincode",
                                  nameController: controller.pinCodeController),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: Responsive2.responsiveValue(
                            context,
                            mobile: 10,
                            tablet: 12,
                            laptop: 18,
                          ),
                        ),
                        TextContainersFields(
                            hint: "Enter your address line",
                            title: "Address Line",
                            nameController: controller.addressLineController),
                        SizedBox(
                          height: Responsive2.responsiveValue(
                            context,
                            mobile: 12,
                            tablet: 12,
                            laptop: 20,
                          ),
                        ),
                        CommonButton(
                          buttoncolor: context.dynamicColor(
                              light: CustomColor.butoonBlue,
                              dark: CustomColor.butoonBlue),
                          onTap: () {
                            print(
                                "${controller.nameController.value.text}\n ${controller.phoneNoController.value.text}\n ${controller.emailController.value.text} \n${controller.gender.value} \n ${controller.dob.value} \n ${controller.idProofController.value.text} \n ${controller.nationality.value} \n${controller.state.value}\n ${controller.city.value} \n ${controller.pinCodeController.value.text} \n ${controller.addressLineController.value.text}");
                            controller.regUsersList.add(IndianRegModel(
                                name: controller.nameController.value.text,
                                email: controller.emailController.value.text,
                                phone: controller.phoneNoController.value.text,
                                dob: controller.dob.value!,
                                gender: controller.gender.value!,
                                idProof:
                                    controller.idProofController.value.text,
                                imgPath: controller.imgPath.value,
                                addressLine:
                                    controller.addressLineController.value.text,
                                pinCode:
                                    controller.pinCodeController.value.text,
                                country: controller.nationality.value!,
                                state: controller.state.value!,
                                place: controller.city.value!));

                            print(
                                "----- ${controller.regUsersList.value.length}");
                            controller.clearData();
                            // if (_createRoomFormKey.currentState!.validate()) {
                            //   controller.createPartyRoom();
                            // }
                          },
                          height: Responsive2.responsiveValue(context,
                              mobile: 40, laptop: 50, tablet: 40),
                          width: double.maxFinite,
                          child: TextWidget(
                            text: "Add Member",
                            style: TextStyle(
                                fontSize: Responsive2.responsiveValue(context,
                                    mobile: 16, laptop: 22, tablet: 16),
                                fontWeight: FontWeight.w600),
                            textColor: context.dynamicColor(
                              light: CustomColor.white,
                              dark: CustomColor.white,
                            ),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ));
  }
}
