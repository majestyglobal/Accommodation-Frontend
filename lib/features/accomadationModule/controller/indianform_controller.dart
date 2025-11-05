import 'dart:convert';
import 'package:accomodation_admin/features/login_screens/repository/indian_reg_repo.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';



class IndianFormController extends GetxController {

  TextEditingController nameController = TextEditingController();
  TextEditingController phoneNoController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController idProofController = TextEditingController();
  TextEditingController pinCodeController = TextEditingController();
  TextEditingController addressLineController = TextEditingController();
  TextEditingController purposeController = TextEditingController();

  RxnString nationality = RxnString();
RxnString state = RxnString();
RxnString city = RxnString();
RxnString gender = RxnString();
RxnString dob = RxnString();
RxnString startDate = RxnString();
RxnString endDate = RxnString();
Rxn<dynamic> imgPath = Rxn<dynamic>();
RxList<IndianRegModel> regUsersList = <IndianRegModel>[].obs;
RxBool isRegLoading = false.obs;

clearData(){
 nameController = TextEditingController();
 phoneNoController = TextEditingController();
 emailController = TextEditingController();
idProofController = TextEditingController();
 pinCodeController = TextEditingController();
addressLineController = TextEditingController();
purposeController = TextEditingController();

nationality.value = null;
state.value = null;
city.value = null;
gender.value = null;
dob.value = null;
startDate.value = null;;
 endDate.value = null;
  imgPath.value = null;
  }


  uploadAdharImage() async{

  }
Future<void> regIndian() async {
  try {
    final payload =  {
      "groupInfo": {
        "purpose": purposeController.text,
        "commonAddress": {
          "line1": regUsersList[0].addressLine,
          "city": regUsersList[0].place,
          "state": regUsersList[0].state,
          "pincode": regUsersList[0].pinCode,
        },
      },
      "stayDates": {
        "fromDate": startDate.value,
        "toDate": endDate.value,
      },
      "members": regUsersList.map((member) => {
        "isLeader": true,
        "fullName": member.name,
        "dob": member.dob,
        "gender": member.gender,
        "phone": member.phone,
        "relationship": "self",
        "idProof": {
          "type": "Aadhaar",
          "number": member.idProof,
        },
      }).toList(),
    };

//     {
//     "groupInfo": {
//         "purpose": "Family Visit",
//         "commonAddress": {
//             "line1": "123 Main St",
//             "city": "Puttaparthi",
//             "state": "Andhra Pradesh",
//             "pincode": "515134"
//         }
//     },
//     "stayDates": {
//         "fromDate": "2025-10-24",
//         "toDate": "2025-10-26"
//     },
//     "members": [
//         {
//             "isLeader": true,
//             "fullName": "Ravi Kumar",
//             "dob": "1985-04-10",
//             "gender": "Male",
//             "phone": "9876543210",
//             "relationship": "self",
//             "idProof": {
//                 "type": "Aadhaar",
//                 "number": "123456789012"
//             }
//         },
//         {
//             "isLeader": false,
//             "fullName": "Priya Kumar",
//             "dob": "1990-07-20",
//             "gender": "F",
//             "phone": "9876543211",
//             "relationship": "spouse",
//             "idProof": {
//                 "type": "Aadhaar",
//                 "number": "210987654321"
//             }
//         }
//     ]
// };
   

    print("📦 Payload being sent:");
    print(const JsonEncoder.withIndent('  ').convert(payload));

    final response = await WalkinRegRepo.registerUser(payload);

    if (response['meta']?['statusCode'] == 200) {
      print("✅ Success Response:");
      print(response['data']);
       Get.snackbar(
        "Success",
        "Registration successfull\n Your booking Id is ${response["data"]?["groupNumber"]}",
      );
      clearData();
      regUsersList.clear();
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

}


class IndianRegModel{
  final String name;
  final String email;
  final String phone;
  final String dob;
  final String gender;
  final String idProof;
  final dynamic imgPath;
  final String addressLine;
  final String pinCode;
  final String country;
  final String state;
  final String place;

  IndianRegModel({required this.name, required this.email, required this.phone, required this.dob, required this.gender, required this.idProof, required this.imgPath, required this.addressLine, required this.pinCode, required this.country, required this.state, required this.place});

  
}
