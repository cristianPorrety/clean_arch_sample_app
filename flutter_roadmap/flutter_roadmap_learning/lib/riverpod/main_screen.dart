


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'main_screen.g.dart';

@riverpod
String helloWorld(Ref ref) {
  return 'Hello world';
}


class MainRiverpodScreen extends StatelessWidget {
  const MainRiverpodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final String value = ref.watch(helloWorldProvider);
    return const Scaffold(
      body: SizedBox(
        width: double.infinity, height: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("hahaha")
          ],
        ),
      ),
    );
  }

}


