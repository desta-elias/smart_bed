import 'package:flutter/material.dart';
import 'package:frontend/page/login.dart';
import 'package:frontend/page/registor.dart';

class LoginRegistor extends StatefulWidget {
  const LoginRegistor({super.key});

  @override
  State<LoginRegistor> createState() => _LoginRegistorState();
}

class _LoginRegistorState extends State<LoginRegistor> {
  bool isshow = true;
  void toggle() {
    setState(() {
      isshow = !isshow;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isshow == true) {
      return Login(toggle: toggle);
    } else {
      return Registor(toggle: toggle);
    }
  }
}
