import 'package:flutter/material.dart';

class MyInfo extends StatelessWidget {
  final String title;
  final String info;

  const  MyInfo({required this.title, required this.info, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(
          info,
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
