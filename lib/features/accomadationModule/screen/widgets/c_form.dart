
import 'dart:typed_data';
import 'package:accomodation_admin/components/custom_widgets/image_picker.dart';
import 'package:accomodation_admin/components/style_and_decorators/custom_colors.dart';
import 'package:accomodation_admin/components/utils/dynamic_colors.dart';
import 'package:accomodation_admin/components/utils/text_widgets.dart';
import 'package:accomodation_admin/features/accomadationModule/controller/c_form_controller.dart';
import 'package:accomodation_admin/features/accomadationModule/screen/widgets/widhets.dart';
import 'package:accomodation_admin/features/counterUser/responsive.dart';
import 'package:accomodation_admin/widgets/common_textfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class CFormSection extends StatelessWidget {
  CFormSection({super.key});
  final CFormController cFormController =
      Get.put(CFormController());
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CForm(),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: SizedBox(
              width: 400,
              child: Obx(() {
                final users = cFormController.overciersUsersList;
            
                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ✅ User list section
                      const SizedBox(height: 12,),
                      ListView.builder(
                        shrinkWrap: true,
                        physics:
                            const NeverScrollableScrollPhysics(), // important
                        itemCount: users.length,
                        itemBuilder: (context, index) {
                          final user = users[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom:  6.0),
                            child: OvercersCard(
                              name: user.name,
                              country: user.nationality,
                              age: user.dob.toString(), passport: user.passportNo, visa: user.visaNumber,
                            ),
                          );
                        },
                      ),
            
                      const SizedBox(height: 8),
            
                      if (users.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                           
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
                                        cFormController
                                                .stayStartDate.value =
                                            pickedDate
                                                .toString()
                                                .substring(0, 10);
                                      },
                                      nameController: TextEditingController(
                                        text: cFormController
                                            .stayStartDate.value,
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
                                        cFormController.stayEndDtae.value =
                                            pickedDate
                                                .toString()
                                                .substring(0, 10);
                                      },
                                      nameController: TextEditingController(
                                        text: cFormController.stayEndDtae.value,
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
                                  cFormController.regUser();
                                  // indianFormController.regIndian();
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


class CForm extends StatelessWidget {
   CForm({
    super.key,
  });

  final CFormController controller = Get.put(CFormController());

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Responsive2.responsiveValue(context, mobile: Get.width*0.9, laptop: 580, tablet: Get.width*0.9),
      decoration: BoxDecoration(
        border: Border.all(style: BorderStyle.none),
        borderRadius: BorderRadius.circular(7),
        color: CustomColor.white,
        image: const DecorationImage(image: AssetImage("assets/png/logo.png"), fit: BoxFit.fill, opacity: 0.2)),
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: SingleChildScrollView(
        child: Obx(
          () => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text("Form C",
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
                            color: CustomColor.black
                          ),
                ),
              ),
              SizedBox(height: Responsive2.responsiveValue(
                            context,
                            mobile: 4,
                            tablet: 5,
                            laptop: 7,
                          )),
                          Text("Create a customer profile and complete the registration process.",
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
                          color: const Color.fromARGB(255, 122, 120, 120)
                        ),
              ),
              SizedBox(
                height: Responsive2.responsiveValue(
                            context,
                            mobile: 12,
                            tablet: 14,
                            laptop: 25,
                          ),
              ),
              const SubHedding(title: "Personal Details",),
              const SubHeddingbelowHeight(),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(style: BorderStyle.none),
                  borderRadius: BorderRadius.circular(6),
                  color: const Color.fromARGB(255, 190, 201, 200).withOpacity(0.5)
                ),
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextContainersFields(
                                          hint: "Enter your surname",
                                          title: "Surname",
                                          nameController: controller.surNameController),
                                          const heightForForm(),
                  TextContainersFields(
                  hint: "Enter your name",
                  title: "Name",
                  nameController: controller.nameController),
              const heightForForm(),
              const HeadderCommon(name: 'Gender',),
              Obx(
                () => 
                Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            genderOption('Male', controller.gender.value, context, (value) {
                              controller.gender.value = value;
                            },),
                            const SizedBox(width: 16),
                            genderOption('Female', controller.gender.value, context, (value) {
                              controller.gender.value = value;
                            },),
                            const SizedBox(width: 16),
                            genderOption('Other', controller.gender.value, context, (value) {
                              controller.gender.value = value;
                            },),
                          ],
                      ),
              ),
                  const heightForForm(),
                     Obx(
                      () =>  TextContainersFields(
                                       hint: "DD-MM-YYYY",
                                       title: "Date of Birth",
                                       isReadOnly: true,
                                       onTap: () async{
                                       DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime(2000),
                            firstDate: DateTime(1900),
                            lastDate: DateTime.now(),
                          );
                        
                          controller.dob.value = pickedDate.toString().substring(0,10);
                                     },
                                       nameController: TextEditingController(text: controller.dob.value)),
                     ),  
                const heightForForm(),
                const HeadderCommon(name: 'Category of Travel',),
              Obx(
                () => 
                Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            genderOption('Tourist', controller.categoryOfTravel.value, context, (value) {
                              controller.categoryOfTravel.value = value;
                            },),
                            const SizedBox(width: 16),
                            genderOption('PIO', controller.categoryOfTravel.value, context, (value) {
                              controller.categoryOfTravel.value = value;
                            },),
                            const SizedBox(width: 16),
                            genderOption('OCI', controller.categoryOfTravel.value, context, (value) {
                              controller.categoryOfTravel.value = value;
                            },),
                            const SizedBox(width: 16),
                            genderOption('Other', controller.categoryOfTravel.value, context, (value) {
                              controller.categoryOfTravel.value = value;
                            },),
                          ],
                      ),
              ),
              Obx(
                () => controller.categoryOfTravel.value == "Other"?
                Column(
                  children: [
                    const heightForForm(),
                    TextContainersFields(
                      hint: "whats...",
                      title: "If Other, Mention",
                      nameController: controller.otherCategoryOfTravelController),
                  ],
                ) : const SizedBox(),
              ),
              const heightForForm(),
              const HeadderCommon(name: 'Nationality',),
                                  CommonDropdown(value: controller.nationality.value, items: const ["India", "Nepal", "Germany"], onChanged: (value) {
                                    controller.nationality.value = value;
                                  }, hint: "Select nationality",),
                  ],
                ),
              ),
              const heightForForm(),
              const SubHedding(title: "Address in country where residing permanently"),
              const SubHeddingbelowHeight(),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(style: BorderStyle.none),
                  borderRadius: BorderRadius.circular(6),
                  color: const Color.fromARGB(255, 190, 201, 200).withOpacity(0.5)
                ),
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const HeadderCommon(name: 'Country',),
                                        CommonDropdown(value: controller.nativeCountryController.value, items: const ["India", "Nepal", "Germany"], onChanged: (value) {
                                          controller.nativeCountryController.value = value;
                                        }, hint: "Select Country",),
                    const heightForForm(),
                    TextContainersFields(
                      hint: "Enter City",
                      title: "City",
                      nameController: controller.nativeCityController),
                      const heightForForm(),
                      TextContainersFields(
                      hint: "Enter permanent Address",
                      title: "Permanent Address",
                      nameController: controller.permenentAddressController),
                      ],
                ),
              ),
              const heightForForm(),
              const SubHedding(title: "Home address or reference in India, if any"),
              const SubHeddingbelowHeight(),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(style: BorderStyle.none),
                  borderRadius: BorderRadius.circular(6),
                  color: const Color.fromARGB(255, 190, 201, 200).withOpacity(0.5)
                ),
                padding: const EdgeInsets.all(12),
                child: Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const HeadderCommon(name: 'Any home address or reference in India',),
                    Obx(
                      () => 
                      Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  genderOption('None', controller.referenceInIndia.value, context, (value) {
                                    controller.referenceInIndia.value = value;
                                  },),
                                  const SizedBox(width: 16),
                                  genderOption('Prasanthi Nilayam', controller.referenceInIndia.value, context, (value) {
                                    controller.referenceInIndia.value = value;
                                  },),
                                  const SizedBox(width: 16),
                                  genderOption('Other', controller.referenceInIndia.value, context, (value) {
                                    controller.referenceInIndia.value = value;
                                  },),
                                ],
                            ),
                    ),
                    Obx(
                      () => controller.referenceInIndia.value == "Other"?
                       Column(
                        children: [
                          const heightForForm(),
                          TextContainersFields(
                            hint: "mention...",
                            title: "If any other, Mention",
                            nameController: controller.otherReferenceInIndiaController),
                        ],
                      ) : const SizedBox(),
                    ),                  
                  ],
                ),
              ),
                const heightForForm(),
                const SubHedding(title: "Passport Details"),
                const SubHeddingbelowHeight(),
                Container(
                  decoration: BoxDecoration(
                  border: Border.all(style: BorderStyle.none),
                  borderRadius: BorderRadius.circular(6),
                  color: const Color.fromARGB(255, 190, 201, 200).withOpacity(0.5)
                ),
                padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextContainersFields(
                  hint: "Enter passport number",
                  title: "Passport Number",
                  nameController: controller.passportNoController),
                                const heightForForm(),
                                Row(
                  children: [
                     Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const HeadderCommon(name: 'Country of issue',),
                                    CommonDropdown(value: controller.passportCountryOfIssueController.value, items: const ["India", "Nepal", "Germany"], onChanged: (value) {
                                      controller.passportCountryOfIssueController.value = value;
                                    }, hint: "Select country",),
                        ],
                      ),
                    ),
                    SizedBox(width: Responsive2.responsiveValue(context, mobile: 4, laptop: 12, tablet: 5),),
                     Expanded(
                      child: TextContainersFields(
                  hint: "Enter city name",
                  title: "City of Issue",
                  nameController: controller.passportCityOfIssueController),
                    )
                  ],
                                ),
                  const heightForForm(),
                  Row(
                  children: [
                     Expanded(
                      child: Obx(
                                              () =>  TextContainersFields(
                                     hint: "DD-MM-YYYY",
                                     title: "Date of Issue",
                                     isReadOnly: true,
                                     onTap: () async{
                                     DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime(2000),
                          firstDate: DateTime(1900),
                          lastDate: DateTime.now(),
                        );
                                
                        controller.passportIssueDate.value = pickedDate.toString().substring(0,10);
                                   },
                                     nameController: TextEditingController(text: controller.passportIssueDate.value)),
                                             ),
                    ),
                    SizedBox(width: Responsive2.responsiveValue(context, mobile: 4, laptop: 12, tablet: 5),),
                       Expanded(
                      child: Obx(
                                              () =>  TextContainersFields(
                                     hint: "DD-MM-YYYY",
                                     title: "Valid Till which Date",
                                     isReadOnly: true,
                                     onTap: () async{
                                     DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime(2000),
                          firstDate: DateTime(1900),
                          lastDate: DateTime.now(),
                        );
                                
                        controller.passportValidDtae.value = pickedDate.toString().substring(0,10);
                                   },
                                     nameController: TextEditingController(text: controller.passportValidDtae.value)),
                                             ),
                    ),
                  ],
                                ),
                    ],
                  ),
                ),
              const heightForForm(),
              const SubHedding(title: "Visa Details"),
              const SubHeddingbelowHeight(),
                Container(
                  decoration: BoxDecoration(
                  border: Border.all(style: BorderStyle.none),
                  borderRadius: BorderRadius.circular(6),
                  color: const Color.fromARGB(255, 190, 201, 200).withOpacity(0.5)
                ),
                padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextContainersFields(
                      hint: "Enter number",
                      title: "Visa No/ OCI No / PIO No",
                      nameController: controller.visaNoController),
                                    const heightForForm(),
                                    Row(
                      children: [
                         Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const HeadderCommon(name: 'Country of issue',),
                                        CommonDropdown(value: controller.visaCountryOfIssueController.value, items: const ["India", "Nepal", "Germany"], onChanged: (value) {
                                          controller.visaCountryOfIssueController.value = value;
                                        }, hint: "Select country",),
                            ],
                          ),
                        ),
                        SizedBox(width: Responsive2.responsiveValue(context, mobile: 4, laptop: 12, tablet: 5),),
                         Expanded(
                          child: TextContainersFields(
                      hint: "Enter city",
                      title: "City of Isuue",
                      nameController: controller.visaCityOfIssueController),
                        )
                      ],
                                    ),
                      const heightForForm(),
                      Row(
                      children: [
                         Expanded(
                          child: Obx(
                                                  () =>  TextContainersFields(
                                         hint: "DD-MM-YYYY",
                                         title: "Date of Issue",
                                         isReadOnly: true,
                                         onTap: () async{
                                         DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime(2000),
                              firstDate: DateTime(1900),
                              lastDate: DateTime.now(),
                            );
                                    
                            controller.visaIssueDate.value = pickedDate.toString().substring(0,10);
                                       },
                                         nameController: TextEditingController(text: controller.visaIssueDate.value)),
                                                 ),
                        ),
                        SizedBox(width: Responsive2.responsiveValue(context, mobile: 4, laptop: 12, tablet: 5),),
                           Expanded(
                          child: Obx(
                                                  () =>  TextContainersFields(
                                         hint: "DD-MM-YYYY",
                                         title: "Valid Till which Date",
                                         isReadOnly: true,
                                         onTap: () async{
                                         DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime(2000),
                              firstDate: DateTime(1900),
                              lastDate: DateTime.now(),
                            );
                                    
                            controller.visaValidDate.value = pickedDate.toString().substring(0,10);
                                       },
                                         nameController: TextEditingController(text: controller.visaValidDate.value)),
                                                 ),
                        ),
                      ],
                                    ),
                                    const heightForForm(),
                                    const HeadderCommon(name: 'Type of Visa',),
                                    Obx(
                      () => 
                      Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  genderOption('Tourist', controller.visaType.value, context, (value) {
                                    controller.visaType.value = value;
                                  },),
                                  const SizedBox(width: 16),
                                  genderOption('PIO', controller.visaType.value, context, (value) {
                                    controller.visaType.value = value;
                                  },),
                                  const SizedBox(width: 16),
                                  genderOption('OCI', controller.visaType.value, context, (value) {
                                    controller.visaType.value = value;
                                  },),
                                  const SizedBox(width: 16),
                                  genderOption('Other', controller.visaType.value, context, (value) {
                                    controller.visaType.value = value;
                                  },),
                                ],
                            ),
                                    ),
                                    Obx(
                                      () => controller.visaType.value == "Other"?
                                      Column(
                                        children: [
                                          const heightForForm(),
                                          TextContainersFields(
                                                                hint: "visa type",
                                                                title: "If Other mention",
                                                                nameController: controller.otherVisaTypeController),
                                        ],
                                      ) : const SizedBox(),
                                    ),
                    ],
                  ),
                ),
                const heightForForm(),
                const SubHedding(title: "Arrival Information"),
                const SubHeddingbelowHeight(),
                            Container(
                              decoration: BoxDecoration(
                  border: Border.all(style: BorderStyle.none),
                  borderRadius: BorderRadius.circular(6),
                  color: const Color.fromARGB(255, 190, 201, 200).withOpacity(0.5)
                ),
                padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TextContainersFields(
                                                  hint: "Enter country name",
                                                  title: "Arrived in India from which country",
                                                  nameController: controller.arrivalFromWhichCityController),
                                                const heightForForm(),
                                   TextContainersFields(
                                                  hint: "Enter city name",
                                                  title: "City/ Place in above country",
                                                  nameController: controller.arrivalFromWhichCountryController),
                                                
                                                  const heightForForm(),
                                                  Row(
                                                  children: [
                                                     Expanded(
                                                      child: Obx(
                                                  () =>  TextContainersFields(
                                         hint: "DD-MM-YYYY",
                                         title: "Date of Arrival in India",
                                         isReadOnly: true,
                                         onTap: () async{
                                         DateTime? pickedDate = await showDatePicker(
                                                          context: context,
                                                          initialDate: DateTime(2000),
                                                          firstDate: DateTime(1900),
                                                          lastDate: DateTime.now(),
                                                        );
                                    
                                                        controller.dateOfArrivalInIndia.value = pickedDate.toString().substring(0,10);
                                       },
                                         nameController: TextEditingController(text: controller.dateOfArrivalInIndia.value)),
                                                 ),
                                                    ),
                                                    SizedBox(width: Responsive2.responsiveValue(context, mobile: 4, laptop: 12, tablet: 5),),
                                                       Expanded(
                                                      child: Obx(
                                                  () =>  TextContainersFields(
                                         hint: "DD-MM-YYYY",
                                         title: "Date of Arrival in Ashram",
                                         isReadOnly: true,
                                         onTap: () async{
                                         DateTime? pickedDate = await showDatePicker(
                                                          context: context,
                                                          initialDate: DateTime(2000),
                                                          firstDate: DateTime(1900),
                                                          lastDate: DateTime.now(),
                                                        );
                                    
                                                        controller.dateOfArrivalInAshram.value = pickedDate.toString().substring(0,10);
                                       },
                                         nameController: TextEditingController(text: controller.dateOfArrivalInAshram.value)),
                                                 ),
                                                    ),
                                                  ],
                                                ),
                                                const heightForForm(),
                                                Row(
                                                  children: [
                                                     Expanded(
                                                      child: TextContainersFields(
                                                  hint: "Enter time",
                                                  title: "Time of Arrival in Ashram",
                                                  nameController: controller.timeOfArrivalInAshramController),
                                                    ),
                                                    SizedBox(width: Responsive2.responsiveValue(context, mobile: 4, laptop: 12, tablet: 5),),
                                                       Expanded(
                                                      child: TextContainersFields(
                                                  hint: "Enter days",
                                                  title: "Staying how many days in Ashram",
                                                  nameController: controller.stayingDaysInAshramController),
                                                    ),
                                                  ],
                                                ),
                                ],
                              ),
                            ),
              
              const heightForForm(),
              const SubHedding(title: "Other Details"),
              const SubHeddingbelowHeight(),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(style: BorderStyle.none),
                  borderRadius: BorderRadius.circular(6),
                  color: const Color.fromARGB(255, 190, 201, 200).withOpacity(0.5)
                ),
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const HeadderCommon(name: 'Whether employed in India',),
                    Obx(
                      () => 
                      Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  genderOption('No', controller.wetherEmployedInIndia.value, context, (value) {
                                    controller.wetherEmployedInIndia.value = value;
                                  },),
                                  const SizedBox(width: 16),
                                  genderOption('Yes', controller.wetherEmployedInIndia.value, context, (value) {
                                    controller.wetherEmployedInIndia.value = value;
                                  },),
                                  
                                ],
                            ),
                    ),
                    const heightForForm(),
                    const HeadderCommon(name: 'Purpose of Visit',),
                    Obx(
                      () => 
                      Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  genderOption('Tourist', controller.purposeOfVisit.value, context, (value) {
                                    controller.purposeOfVisit.value = value;
                                  },),
                                  const SizedBox(width: 16),
                                  genderOption('Other', controller.purposeOfVisit.value, context, (value) {
                                    controller.purposeOfVisit.value = value;
                                  },),
                                ],
                            ),
                    ),
                    Obx(
                      () => controller.purposeOfVisit.value == "Other"?
                      Column(
                        children: [
                          const heightForForm(),
                          TextContainersFields(
                            hint: "mention",
                            title: "If other, Mention",
                            nameController: controller.otherPurposeOfVisitController),
                        ],
                      ) : const SizedBox(),
                    ),
                    const heightForForm(),
                    TextContainersFields(
                      hint: "Enter destination",
                      title: "Proposed Next Destination in India",
                      nameController: controller.proposedNextDestinationController),
                    const heightForForm(),
                    TextContainersFields(
                      hint: "Enter number",
                      title: "Contact Mobile No/ Telephone No in India",
                      nameController: controller.indianContactController),
                    const heightForForm(),
                    TextContainersFields(
                      hint: "Enter number",
                      title: "Contact Mobile No/ Telephone No in your Country",
                      nameController: controller.nativeContactController),
                  ],
                ),
              ),
              
              const heightForForm(),
              Text("I certify that all information presented here is true and I agree to abide by the rules and regulations of Ashram during my stay",          
                            style: TextStyle(
                        fontSize: Responsive2.responsiveValue(
                          context,
                          mobile: 10,
                          tablet: 11,
                          laptop: 13,
                        ),
                        fontWeight: Responsive2.responsiveValue(
                          context,
                          mobile: FontWeight.w300,
                          tablet: FontWeight.w300,
                          laptop: FontWeight.w400,
                        ),
                        color: CustomColor.black
                      ),
                            ),
                            const heightForForm(),
              const HeadderCommon(name: "Signature Image"),
              Obx(
                () => controller.signImgPath.value != null?
                 Container(
                  height: Responsive2.responsiveValue(
                              context,
                              mobile: 70,
                              tablet: 85,
                              laptop: 100,
                            ), width:  Responsive2.responsiveValue(
                              context,
                              mobile: 120,
                              tablet: 150,
                              laptop: 200,
                            ),
                  decoration: BoxDecoration(
                    border: Border.all(style: BorderStyle.none),
                    borderRadius: BorderRadius.circular(7),
                    image: DecorationImage(image: MemoryImage(controller.signImgPath.value! as Uint8List))
                  ),          
                ) : const SizedBox(),
              ),
              CommonButton(buttoncolor: CustomColor.greyTextColor, onTap: () {
                showImagePickPopup(context, (value) {
                  controller.signImgPath.value = value;
                }, null);
              }, height: 35, width:  Responsive2.responsiveValue(
                            context,
                            mobile: 120,
                            tablet: 150,
                            laptop: 200,
                          ), child: const Text("Pick Image")),
              SizedBox(
                height: Responsive2.responsiveValue(
                            context,
                            mobile: 10,
                            tablet: 12,
                            laptop: 18,
                          ),
              ),
                 SizedBox(
                height: Responsive2.responsiveValue(
                            context,
                            mobile: 12,
                            tablet: 12,
                            laptop: 20,
                          ),
              ),
              CommonButton(buttoncolor: context.dynamicColor(
                                  light:
                      CustomColor.butoonBlue,
                                  dark:CustomColor.butoonBlue), onTap: () async{
                            print('''
Surname: ${controller.surNameController.text}
Name: ${controller.nameController.text}
Gender: ${controller.gender.value}
DOB: ${controller.dob.value}
Category of Travel: ${controller.categoryOfTravel.value == "Other"
    ? controller.otherCategoryOfTravelController.text
    : controller.categoryOfTravel.value}
Nationality: ${controller.nationality.value}
Permanent Address: ${controller.permenentAddressController.text}
Native City: ${controller.nativeCityController.text}
Native Country: ${controller.nativeCountryController.value}
Reference in India: ${controller.referenceInIndia.value == "Other"
    ? controller.otherReferenceInIndiaController.text
    : controller.referenceInIndia.value}
Passport No: ${controller.passportNoController.text}
Passport City of Issue: ${controller.passportCityOfIssueController.text}
Passport Country of Issue: ${controller.passportCountryOfIssueController.value}
Passport Issue Date: ${controller.passportIssueDate.value}
Passport Valid Date: ${controller.passportValidDtae.value}
Visa No: ${controller.visaNoController.text}
Visa City of Issue: ${controller.visaCityOfIssueController.text}
Visa Country of Issue: ${controller.visaCountryOfIssueController.value}
Visa Issue Date: ${controller.visaIssueDate.value}
Visa Valid Date: ${controller.visaValidDate.value}
Visa Type: ${controller.visaType.value == "Other"
    ? controller.otherVisaTypeController.text
    : controller.visaType.value}
Arrival From Country: ${controller.arrivalFromWhichCountryController.text}
Arrival From City: ${controller.arrivalFromWhichCityController.text}
Date of Arrival in India: ${controller.dateOfArrivalInIndia.value}
Date of Arrival in Ashram: ${controller.dateOfArrivalInAshram.value}
Time of Arrival in Ashram: ${controller.timeOfArrivalInAshramController.text}
Staying Days in Ashram: ${controller.stayingDaysInAshramController.text}
Whether Employed in India: ${controller.wetherEmployedInIndia.value}
Purpose of Visit: ${controller.purposeOfVisit.value == "Other"
    ? controller.otherPurposeOfVisitController.text
    : controller.purposeOfVisit.value}
Proposed Next Destination: ${controller.proposedNextDestinationController.text}
Indian Contact: ${controller.indianContactController.text}
Native Contact: ${controller.nativeContactController.text}
''');
await controller.addMember(CformRegModel(
                                        controller.surNameController.text, 
                                        controller.nameController.text, 
                                        controller.gender.value!, 
                                        controller.dob.value!, 
                                        controller.categoryOfTravel.value == "Other"? controller.otherCategoryOfTravelController.text : controller.categoryOfTravel.value!, 
                                        controller.nationality.value!, 
                                        controller.permenentAddressController.text, 
                                        controller.nativeCityController.text, 
                                        controller.nativeCountryController.value!, 
                                        controller.referenceInIndia.value == "Other"? controller.otherReferenceInIndiaController.text : controller.referenceInIndia.value!, 
                                        controller.passportNoController.text, 
                                        controller.passportCityOfIssueController.text, 
                                        controller.passportCountryOfIssueController.value!, 
                                        controller.passportIssueDate.value!,                                         
                                        controller.passportValidDtae.value!, 
                                        controller.visaNoController.text,
                                        controller.visaCityOfIssueController.text, 
                                        controller.visaCountryOfIssueController.value!, 
                                        controller.visaIssueDate.value!, 
                                        controller.visaValidDate.value!, 
                                        controller.visaType.value == "Other"? controller.otherVisaTypeController.text : controller.visaType.value!, 
                                        controller.arrivalFromWhichCountryController.text, 
                                        controller.arrivalFromWhichCityController.text, 
                                        controller.dateOfArrivalInIndia.value!, 
                                        controller.dateOfArrivalInAshram.value!, 
                                        controller.timeOfArrivalInAshramController.text, 
                                        controller.stayingDaysInAshramController.text, 
                                        controller.wetherEmployedInIndia.value!, 
                                        controller.purposeOfVisit.value == "Other"? controller.otherPurposeOfVisitController.text : controller.purposeOfVisit.value!, 
                                        controller.proposedNextDestinationController.text, 
                                        controller.indianContactController.text, 
                                        controller.nativeContactController.text));


                                    //  controller.overciersUsersList.add(
                                    //   CformRegModel(
                                    //     controller.surNameController.text, 
                                    //     controller.nameController.text, 
                                    //     controller.gender.value!, 
                                    //     controller.dob.value!, 
                                    //     controller.categoryOfTravel.value == "Other"? controller.otherCategoryOfTravelController.text : controller.categoryOfTravel.value!, 
                                    //     controller.nationality.value!, 
                                    //     controller.permenentAddressController.text, 
                                    //     controller.nativeCityController.text, 
                                    //     controller.nativeCountryController.value!, 
                                    //     controller.referenceInIndia.value == "Other"? controller.otherReferenceInIndiaController.text : controller.referenceInIndia.value!, 
                                    //     controller.passportNoController.text, 
                                    //     controller.passportCityOfIssueController.text, 
                                    //     controller.passportCountryOfIssueController.value!, 
                                    //     controller.passportIssueDate.value!,                                         
                                    //     controller.passportValidDtae.value!, 
                                    //     controller.visaNoController.text,
                                    //     controller.visaCityOfIssueController.text, 
                                    //     controller.visaCountryOfIssueController.value!, 
                                    //     controller.visaIssueDate.value!, 
                                    //     controller.visaValidDate.value!, 
                                    //     controller.visaType.value == "Other"? controller.otherVisaTypeController.text : controller.visaType.value!, 
                                    //     controller.arrivalFromWhichCountryController.text, 
                                    //     controller.arrivalFromWhichCityController.text, 
                                    //     controller.dateOfArrivalInIndia.value!, 
                                    //     controller.dateOfArrivalInAshram.value!, 
                                    //     controller.timeOfArrivalInAshramController.text, 
                                    //     controller.stayingDaysInAshramController.text, 
                                    //     controller.wetherEmployedInIndia.value!, 
                                    //     controller.purposeOfVisit.value == "Other"? controller.otherPurposeOfVisitController.text : controller.purposeOfVisit.value!, 
                                    //     controller.proposedNextDestinationController.text, 
                                    //     controller.indianContactController.text, 
                                    //     controller.nativeContactController.text));
                                // controller.clearAllFields();

                       }, height: Responsive2.responsiveValue(context, mobile: 40, laptop: 50, tablet: 40), width: double.maxFinite, child: TextWidget(
                            text: "Add Member",
                            style: TextStyle(
                    fontSize: Responsive2.responsiveValue(context, mobile: 16, laptop: 22, tablet: 16), fontWeight: FontWeight.w600),
                            textColor: context.dynamicColor(
                                  light: CustomColor.white,
                                  dark: CustomColor.white,
                            ),
                          ),)  
                ],
          ),
        ),
      ),
    ));
  }
}

class SubHeddingbelowHeight extends StatelessWidget {
  const SubHeddingbelowHeight({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: Responsive2.responsiveValue(
                  context,
                  mobile: 3,
                  tablet: 4,
                  laptop: 6,
                ),
    );
  }
}

class SubHedding extends StatelessWidget {
  final String title;
  const SubHedding({
    super.key, required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Text(title,
    style: TextStyle(
                fontSize: Responsive2.responsiveValue(
                  context,
                  mobile: 11,
                  tablet: 12,
                  laptop: 14,
                ),
                fontWeight: Responsive2.responsiveValue(
                  context,
                  mobile: FontWeight.w300,
                  tablet: FontWeight.w300,
                  laptop: FontWeight.w500,
                ),
                color: CustomColor.black
              ),
    );
  }
}

class heightForForm extends StatelessWidget {
  const heightForForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: Responsive2.responsiveValue(
                  context,
                  mobile: 5,
                  tablet: 8,
                  laptop: 12,
                ),
    );
  }
}

class widthForForm extends StatelessWidget {
  const widthForForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: Responsive2.responsiveValue(
                  context,
                  mobile: 3,
                  tablet: 4,
                  laptop: 6,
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
                          mobile: 1,
                          tablet: 2,
                          laptop: 3,
                        )),
                        
      ],
    );
  }
}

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
                  mobile: 1,
                  tablet: 2,
                  laptop: 3,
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

  