import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class KudumbashreeLogo extends StatelessWidget {
  final double size;
  final bool showText;
  final bool darkText;

  const KudumbashreeLogo({
    super.key,
    this.size = 120,
    this.showText = true,
    this.darkText = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
     // mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size * 1.5,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,      
          ),
          child: Image.asset(
            'assets/images/logo.png',
            fit: BoxFit.contain,
          ),
        ),
        if (showText) ...[
          Text(
            'കുടുംബശ്രീ',
            style: TextStyle(
              fontSize: size * 0.22,
              fontWeight: FontWeight.w900,
              color: darkText ? AppColors.textMain : Colors.white,
              fontFamily: 'NotoSansMalayalam',
              height: 1.1,
            ),
          ),
          SizedBox(height: size * 0.05,),
          Text(
            'Accounts App',
            style: TextStyle(
              fontSize: size * 0.12,
              fontWeight: FontWeight.w600,
              color: darkText ? AppColors.textSubMain : Colors.white.withOpacity(0.8),
              letterSpacing: 0.5,
              height: 1.1,
            ),
          ),
        ],
      ],
    );
  }
}
