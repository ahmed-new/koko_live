import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:Kiko/common/widget/custom_shimmer_fill_text.dart';
import 'package:Kiko/common/widget/theme_blur_bg.dart';
import 'package:Kiko/screen/splash_screen/splash_screen_controller.dart';
import 'package:Kiko/utilities/app_res.dart';
import 'package:Kiko/utilities/text_style_custom.dart';
import 'package:Kiko/utilities/theme_res.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SplashScreenController());
    return Scaffold(
      body: Stack(
        children: [
          const ThemeBlurBg(),
          Align(
            alignment: Alignment.center,
            child: CustomShimmerFillText(
              text: AppRes.appName.toUpperCase(),
              baseColor: whitePure(context),
              textStyle: TextStyleCustom.unboundedBlack900(
                  color: whitePure(context), fontSize: 100),
              finalColor: whitePure(context),
              shimmerColor: textDarkGrey(context),
            ),
          )
        ],
      ),
    );
  }
}
