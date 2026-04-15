import 'package:flutter/material.dart';
import 'package:get/get.dart';
class floating extends StatefulWidget {
  const floating({super.key});

  @override
  State<floating> createState() => _floatingState();
}

class _floatingState extends State<floating> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("floting page"),
      ),
      body: Center(
        child: TextButton(onPressed: (){
          Get.back();
        }, child: Text("backk"))
      ),
    );
  }
}
