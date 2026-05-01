// info_page.dart
import 'dart:io';
import 'package:flutter/material.dart';

import 'package:peachdetectionapp/utils/app_color.dart';
import 'package:peachdetectionapp/utils/size_config.dart';

class InfoPage extends StatelessWidget {
  final String title;
  const InfoPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    MySize().init(context);
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(title: Text(title,
        style: TextStyle(color: primaryTextColor,fontWeight: FontWeight.bold),),
        backgroundColor: Colors.transparent,
        centerTitle: true,
      ),
    );
  }
}
