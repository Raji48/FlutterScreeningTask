import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutterscreeningtask/config/constants.dart';
import 'package:flutterscreeningtask/presentation/views/home/home_page.dart';
import 'package:flutterscreeningtask/service/device_register_service.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthScreen extends StatelessWidget {
  AuthScreen({super.key});

  final DeviceRegisterService tweetService = DeviceRegisterService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      appBar: appBarWidget(context),
      body: buildAuthWidget(context),
    );
  }



  Widget buildAuthWidget(BuildContext context) {
    return SafeArea(
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 17, vertical: 17),
          child: Column(
            children: [buildLoginWelcomeTextWidget(),
              buildGoogleBtn(),
              buildSkipButton(context)
            ],
          ),
        ),
      ),
    );
  }

  //To build the welcome context Widget.
  buildLoginWelcomeTextWidget() {
    return Column(
      children: [
        SizedBox(height: 7),
        Text(
          signInOrSignUp,
          style: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 50),
        Image.network(
          hotelImageUrl,
         height: 300,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        SizedBox(height: 50),
      ],
    );
  }

  //To build the google button
  buildGoogleBtn() {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white, // Google button background color
        foregroundColor: Colors.blue, // Text color
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: Colors.green),
        ),

        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
      onPressed: () {
        signInWithGoogle();
      },
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Icon(Icons.login_outlined, size: 30, color: Colors.blue),
          const SizedBox(width: 15),
          Center(
            child:  Text(
              signInWithGoogleText,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  buildSkipButton(BuildContext context){
 return   Padding(
   padding: const EdgeInsets.all(8.0),
   child: TextButton(
          onPressed: () {
            _navigateToHome(context);
      },
      child: const Text(
        skipAndGotoHome,
      style: TextStyle(
        fontSize: 18,
      decoration: TextDecoration.underline,
       decorationColor: Colors.blueAccent,
       decorationThickness: 2,
      ),
      )),
 );
  }


  appBarWidget(BuildContext context){
    return AppBar(
      title:  Row(
        children: [
          Text(signIn, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.blue),),
          Flexible(
            child: Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                icon: const Icon(Icons.home, size: 28, color: Colors.blueAccent,), // The home icon
                onPressed: () {
                  _navigateToHome(context);
                },
              ),
            ),
          ),
        ],
      ),
      backgroundColor: Colors.white,
    );
  }

  Future<bool> signInWithGoogle() async {
    try {
      final GoogleSignIn signIn = GoogleSignIn.instance;
      unawaited(
        signIn
            .initialize(
              clientId: authClientId,
              serverClientId: authClientServerId,
            )
            .then((_) {
              // Todo : handle Authentication
            }),
      );
      // As per your Requirement Showing UI page
      // it returns always  Response as True
      await GoogleSignIn.instance.authenticate();
      return true;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        // Handle the cancellation specifically
        return true;
      } else {
        return true;
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  _navigateToHome(BuildContext context){
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => HomePage()),
    );
  }
}
