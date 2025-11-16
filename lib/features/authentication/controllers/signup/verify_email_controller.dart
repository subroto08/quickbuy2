import 'dart:async';

import 'package:QuickBuy/common/widgets/success_screen/success_screen.dart';
import 'package:QuickBuy/data/repositories/authentication_repository.dart';
import 'package:QuickBuy/features/authentication/controllers/signup/loader.dart';
import 'package:QuickBuy/utils/constants/image_strings.dart';
import 'package:QuickBuy/utils/constants/text_strings.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';

class VerifyEmailController extends GetxController {
 static VerifyEmailController get instance => Get.find();

//send email
 @override
  void onInit() {
   sendEmailVerification();
   setTimerForAutoRedirect();
    super.onInit();
  }

  //sen email verification link
  sendEmailVerification() async {
   try{
    await AuthenticationRepository.instance.sendEmailVerification();
    SLoader.sucessSnackBar(title: 'Email send',message: 'please check your inbox and verify your email.');
   }catch(e) {
     SLoader.errorSnackBar(title: 'Oh Snap!',message: e.toString());
   }
  }

  // set timer
 setTimerForAutoRedirect() {
  Timer.periodic(const Duration(seconds: 1), (timer) async {
   await FirebaseAuth.instance.currentUser?.reload();
   final user = FirebaseAuth.instance.currentUser;
   if(user?.emailVerified ?? false) {
    timer.cancel();
    Get.off(() => SuccessScreen(
        images: SImages.deliveredEmailIllustration,
        title: SText.yourAccountCreatedTitle,
        subTitle: SText.yourAccountCreatedSubTitle,
        onPressed: () => AuthenticationRepository.instance.screenRedirect(),
    )
    );
   }
  }
  );
 }
 ///manually check
checkEmailVerificationStatus() async {
 final currentUser = FirebaseAuth.instance.currentUser;
 if(currentUser != null && currentUser.emailVerified) {
  Get.off(
      () => SuccessScreen(
       images: SImages.deliveredEmailIllustration,
       title: SText.yourAccountCreatedTitle,
       subTitle: SText.yourAccountCreatedSubTitle,
       onPressed: () => AuthenticationRepository.instance.screenRedirect(),
      )
  );
 }
}
}