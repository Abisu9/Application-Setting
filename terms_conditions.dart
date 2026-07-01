import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TermsConditionsPage extends StatelessWidget {
  const TermsConditionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("terms".tr)),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Text("terms_content".tr, style: const TextStyle(fontSize: 18)),
      ),
    );
  }
}
