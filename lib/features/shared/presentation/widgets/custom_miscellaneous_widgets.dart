import 'package:flutter/material.dart';
import 'package:ywda/core/utils/image_util.dart';

Widget loginDesign() {
  return Positioned(
    top: -15,
    right: -15,
    child: Image.asset(AppImages.design, scale: 2.75),
  );
}

Widget registerDesign() {
  return Positioned(
    bottom: -40,
    right: -30,
    child: Transform.scale(
      scaleY: -1,
      child: Image.asset(AppImages.design, scale: 2.75),
    ),
  );
}
