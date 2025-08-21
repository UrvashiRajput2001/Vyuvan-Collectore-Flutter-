import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:vyuvan_collector/app/modules/home/model/all_loan_emi_model.dart';

import '../respository/home_respository.dart';

class HomeViewModel with ChangeNotifier{
  final _myRepo = HomeRespository();

  bool _loading = false;
  bool get loading => _loading;

  bool _signUpLoading = false;
  bool get signUpLoading => _signUpLoading;

  setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  setOtpLoading(bool value) {
    _signUpLoading = value;
    notifyListeners();
  }



  LoanResponse? _loanResponse;
  LoanResponse? get loanResponse => _loanResponse;


  Future<void> allLoanApi(dynamic headers, BuildContext context) async {
    try {
      setOtpLoading(true); // Start loading indicator

      // Await API response
      final dynamic response = await _myRepo.allLoanApi(headers);

      print('All Details Details $response');


      if(response['subCode'] == 200){

        setOtpLoading(false);
        if (kDebugMode) {
          print("loanDetailsApi response: ${response.toString()}");

        }
         _loanResponse = LoanResponse.fromJson(response);
        // Handle successful response
        // You can update your model or state here

      }else{
        setOtpLoading(false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response['message']),backgroundColor: Colors.red,),
        );

      }

    }catch(error, stackTrace){
      // Handle exceptions
      setOtpLoading(false);

      if (kDebugMode) {
        print("loanDetailsApi exception: ${error.toString()}");
        print("STACK TRACE: ${stackTrace.toString()}");
      }
    }

  }


}