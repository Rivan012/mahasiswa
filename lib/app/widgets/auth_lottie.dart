import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class AuthLottie extends StatelessWidget {
  const AuthLottie({super.key});

  static const assetPath = 'asset/anim_login.json';

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 190,
      child: Lottie.asset(assetPath, fit: BoxFit.contain, repeat: true),
    );
  }
}
