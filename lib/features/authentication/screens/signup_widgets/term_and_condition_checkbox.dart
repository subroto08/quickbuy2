import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../controllers/signup/signup_controller.dart';

class STermAndCondition extends StatelessWidget {
  const STermAndCondition({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = SignupController.instance;
    final dark = SHelperFunctions.isDarkMode(context);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          SizedBox(
            width: 24,
            height: 24,
            child: Obx(() => Checkbox(value: controller.privacyPolicy.value, onChanged: (value) => controller.privacyPolicy.value = !controller.privacyPolicy.value)
            ),
          ),
          const SizedBox(width: SSizes.spaceBtwItems),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '${SText.iAgreeTo} ',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                TextSpan(
                  text: '${SText.privacyPolicy} ',
                  style: Theme.of(context).textTheme.bodyMedium!.apply(
                    color: dark ? SColors.white : SColors.primary,
                    decoration: TextDecoration.underline,
                    decorationColor: dark ? SColors.white : SColors.primary,
                  ),
                ),
                TextSpan(
                  text: '${SText.and} ',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                TextSpan(
                  text: SText.termOfUse,
                  style: Theme.of(context).textTheme.bodyMedium!.apply(
                    color: dark ? SColors.white : SColors.primary,
                    decoration: TextDecoration.underline,
                    decorationColor: dark ? SColors.white : SColors.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
