import 'package:flutter/material.dart';

const facebookBlue = Color(0xff1877f2);

class FacebookLogo extends StatelessWidget {
  final double size;
  const FacebookLogo({super.key, this.size = 72});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: facebookBlue,
        shape: BoxShape.circle,
      ),
      child: ClipOval(
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Text(
            'f',
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Roboto',
              fontWeight: FontWeight.w900,
              fontSize: size * 1.12,
              height: 0.95,
            ),
          ),
        ),
      ),
    );
  }
}
