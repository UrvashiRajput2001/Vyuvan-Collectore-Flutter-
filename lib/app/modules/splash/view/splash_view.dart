import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../components/customText.dart';
import '../../../components/utills/networkavailability.dart';
import '../../../components/values/colors.dart';
import '../viewmodel/splash_view_model.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  SplashViewModel splashServices = SplashViewModel();
  @override
  void initState() {
    super.initState();

    splashServices.checkAuthentication(context);
  }

  @override
  Widget build(BuildContext context) {
    return NoInternetWidget(
      child: SafeArea(
        child: Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [themeColor1, themeColor2],
              ),
            ),

            child: Center(
              child: Image.asset(
                'assets/images/vyuvan_logo.png',
                height: 50,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildLoadingIndicator() {
    return Center(
      child: CircularProgressIndicator(),
    );
  }

}