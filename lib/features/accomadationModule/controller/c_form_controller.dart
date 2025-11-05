import 'dart:convert';

import 'package:accomodation_admin/features/login_screens/repository/indian_reg_repo.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';



class CFormController extends GetxController {

//personal details
  TextEditingController surNameController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  RxnString gender = RxnString();
  RxnString dob = RxnString();
  RxnString categoryOfTravel = RxnString();
  TextEditingController otherCategoryOfTravelController = TextEditingController();
  RxnString nationality = RxnString();

//native address 
  TextEditingController permenentAddressController = TextEditingController();
  TextEditingController nativeCityController = TextEditingController();
  RxnString nativeCountryController = RxnString();

  //reference in india
  RxnString referenceInIndia = RxnString();
  TextEditingController otherReferenceInIndiaController = TextEditingController();


//passport details
TextEditingController passportNoController = TextEditingController();
RxnString passportCountryOfIssueController = RxnString();
TextEditingController passportCityOfIssueController = TextEditingController();
RxnString passportIssueDate = RxnString();
RxnString passportValidDtae = RxnString();


//visa details
TextEditingController visaNoController = TextEditingController();
RxnString visaCountryOfIssueController = RxnString();
TextEditingController visaCityOfIssueController = TextEditingController();
RxnString visaIssueDate = RxnString();
RxnString visaValidDate = RxnString();
RxnString visaType = RxnString();
TextEditingController otherVisaTypeController = TextEditingController();

//arrival information
TextEditingController arrivalFromWhichCountryController = TextEditingController();
TextEditingController arrivalFromWhichCityController = TextEditingController();
RxnString dateOfArrivalInIndia = RxnString();
RxnString dateOfArrivalInAshram = RxnString();
TextEditingController timeOfArrivalInAshramController = TextEditingController();
TextEditingController stayingDaysInAshramController = TextEditingController();


//other details
RxnString wetherEmployedInIndia = RxnString();
RxnString purposeOfVisit = RxnString();
TextEditingController otherPurposeOfVisitController = TextEditingController();
TextEditingController proposedNextDestinationController = TextEditingController();
TextEditingController indianContactController = TextEditingController();
TextEditingController  nativeContactController = TextEditingController();


Rxn<dynamic> signImgPath = Rxn<dynamic>();
RxList<CformRegModel> overciersUsersList = <CformRegModel>[].obs;

//stay end common
RxnString stayStartDate = RxnString();
RxnString stayEndDtae = RxnString();


Future<void> regUser() async {
  try {
    final payload =  {
  "groupInfo": {
    "purpose": "gvhbg",
    "commonAddress": {
      "line1": "hbjjb",
      "city": "hgvhjb"
    }
  },
  "stayDates": {
    "fromDate": stayStartDate.value,
    "toDate": stayEndDtae.value
  },
  "members": overciersUsersList.map((member) => {
      "isLeader": true,
      "phone": "12243",
      "relationship": "self",
      "idProof": {
        "type": "Passport",
        "number": member.passportNo
      },
      "address": {},
      "cform": {
        "applicant_givenname": member.name,
        "applicant_surname": member.surName,
        "applicant_sex": member.gender,
        "dobformat": "DY",
        "applicant_dob": member.dob,
        "applicant_special_category": "9",
        "applicant_nationality": member.nationality,
        "applicant_permaddr": member.permenentAddress,
        "applicant_permcity": member.nativeCity,
        "applicant_permcountry": member.nativeCountry,
        "applicant_refaddr": member.referenceAddress,
        "applicant_refstate": "2",
        "applicant_refstatedistr": "28D",
        "applicant_refpincode": "515134",
        "applicant_passpno": member.passportNo,
        "applicant_passplcofissue": member.passportCityOffIssue,
        "passport_issue_country": member.passportCountryOfIssue,
        "applicant_passpdoissue": member.passportDateOfIssue,
        "applicant_passpvalidtill": member.passportValidDate,
        "applicant_visatype": member.visaType,
        "applicant_visa_subtype_code": "242",
        "applicant_visano": member.visaNumber,
        "applicant_visaplcoissue": member.visaCityOfIssue,
        "visa_issue_country": member.visaCountryOfIssue,
        "applicant_visadoissue": member.visaDateOfIssue,
        "applicant_visavalidtill": member.visaValidDtae,
        "applicant_arrivedfromcountry": member.arrivedIndiaFromwhichCountry,
        "applicant_arrivedfromcity": member.arrivedIndiaFromWhichCity,
        "applicant_arrivedfromplace": "BLR Airport",
        "applicant_doarrivalindia": member.dateOfArrivalInIndia,
        "applicant_doarrivalhotel": member.dateOfArrivalInAshram,
        "applicant_timeofarrivalhotel": member.tmeofArrivalInAshram,
        "applicant_intnddurhotel": 3,//member.stayingDaysInAshram,
        "applicant_purpovisit": member.purposeOfVisit,
        "applicant_mcontactnoperm": member.nativeContactNumber,
        "applicant_contactnoperm": "+12125555678",
        "applicant_mcontactnoinindia": member.indianContactNumber,
        "applicant_contactnoinindia": "08555287390",
        "applicant_next_destination_country_out": member.proposedNextDestinationInIndia,
        "applicant_next_destination_state_IN": "string",
        "applicant_next_destination_city_district_IN": "string",
        "applicant_next_destination_place_IN": "string"
      }
    }).toList(),
};


    print("📦 Payload being sent:");
    print(const JsonEncoder.withIndent('  ').convert(payload));

    final response = await WalkinRegRepo.cformRegUser(payload);

    if (response['meta']?['statusCode'] == 200) {
      print("✅ Success Response:");
      print(response['data']);
       Get.snackbar(
        "Success",
        "Registration successfull\n Your booking Id is ${response["data"]?["groupNumber"]}",
      );
      overciersUsersList.clear();
    } else {
      Get.snackbar(
        "Error",
        response['meta']?['displayMessage'] ?? "Registration failed",
      );
    }
  } catch (e) {
    print("❌ Exception:");
    print(e);
    Get.snackbar("Error", e.toString());
  }
}

addMember (CformRegModel user) {
  //  overciersUsersList.add(user);
  //  clearAllFields();
    final newUser = CformRegModel(
      user.surName, user.name, user.gender, user.dob, user.categoryOfTravel, user.nationality, user.permenentAddress,
       user.nativeCity, user.nativeCountry, user.referenceAddress, user.passportNo, user.passportCityOffIssue, 
       user.passportCountryOfIssue, user.passportDateOfIssue, user.passportValidDate, user.visaNumber,
      user.visaCityOfIssue, user.visaCountryOfIssue, user.visaDateOfIssue, user.visaValidDtae, user.visaType, 
      user.arrivedIndiaFromWhichCity, user.arrivedIndiaFromWhichCity, user.dateOfArrivalInIndia, user.dateOfArrivalInAshram, 
      user.tmeofArrivalInAshram, user.stayingDaysInAshram, user.wetherEmployedInIndia, user.purposeOfVisit, 
      user.proposedNextDestinationInIndia, user.indianContactNumber, user.nativeContactNumber);

   Future(() {
    overciersUsersList.add(newUser);
  }).then((_) {
    clearAllFields();
  });
}

//clear
void clearAllFields() {
  // text controllers
  surNameController.clear();
  nameController.clear();
  otherCategoryOfTravelController.clear();
  permenentAddressController.clear();
  nativeCityController.clear();
  otherReferenceInIndiaController.clear();
  passportNoController.clear();
  passportCityOfIssueController.clear();
  visaNoController.clear();
  visaCityOfIssueController.clear();
  otherVisaTypeController.clear();
  arrivalFromWhichCountryController.clear();
  arrivalFromWhichCityController.clear();
  timeOfArrivalInAshramController.clear();
  stayingDaysInAshramController.clear();
  otherPurposeOfVisitController.clear();
  proposedNextDestinationController.clear();
  indianContactController.clear();
  nativeContactController.clear();

  // RxnString values
  gender.value = null;
  dob.value = null;
  categoryOfTravel.value = null;
  nationality.value = null;
  nativeCountryController.value = null;
  referenceInIndia.value = null;
  passportCountryOfIssueController.value = null;
  passportIssueDate.value = null;
  passportValidDtae.value = null;
  visaCountryOfIssueController.value = null;
  visaIssueDate.value = null;
  visaValidDate.value = null;
  visaType.value = null;
  dateOfArrivalInIndia.value = null;
  dateOfArrivalInAshram.value = null;
  wetherEmployedInIndia.value = null;
  purposeOfVisit.value = null;
  stayStartDate.value = null;
  stayEndDtae.value = null;

  // Rxn<dynamic>
  signImgPath.value = null;
}


}


class CformRegModel{
  final String surName;
  final String name;
  final String gender;
  final String dob;
  final String categoryOfTravel;
  final String nationality;
  final String permenentAddress;
  final String nativeCity;
  final String nativeCountry;
  final String referenceAddress;
  final String passportNo;
  final String passportCityOffIssue;
  final String passportCountryOfIssue;

  final String passportDateOfIssue;
  final String passportValidDate;
  final String visaNumber;
  final String visaCityOfIssue;
  final String visaCountryOfIssue;
  final String visaDateOfIssue;
  final String visaValidDtae;
  final String visaType;

  final String arrivedIndiaFromwhichCountry;
  final String arrivedIndiaFromWhichCity;

  final String dateOfArrivalInIndia;
  final String dateOfArrivalInAshram;
  final String tmeofArrivalInAshram;
  final String stayingDaysInAshram;
  final String wetherEmployedInIndia;
  final String purposeOfVisit;
  final String proposedNextDestinationInIndia;
  final String indianContactNumber;
  final String nativeContactNumber;

  CformRegModel(this.surName, this.name, this.gender, this.dob, this.categoryOfTravel, this.nationality, this.permenentAddress, this.nativeCity, this.nativeCountry, this.referenceAddress, this.passportNo, this.passportCityOffIssue, this.passportCountryOfIssue, this.passportDateOfIssue, this.passportValidDate, this.visaNumber, this.visaCityOfIssue, this.visaCountryOfIssue, this.visaDateOfIssue, this.visaValidDtae, this.visaType, this.arrivedIndiaFromwhichCountry, this.arrivedIndiaFromWhichCity, this.dateOfArrivalInIndia, this.dateOfArrivalInAshram, this.tmeofArrivalInAshram, this.stayingDaysInAshram, this.wetherEmployedInIndia, this.purposeOfVisit, this.proposedNextDestinationInIndia, this.indianContactNumber, this.nativeContactNumber); 
}
