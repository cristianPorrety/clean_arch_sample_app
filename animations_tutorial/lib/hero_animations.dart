

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HeroAnimationsWidget extends StatelessWidget {

  const HeroAnimationsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
        title: const Text('Hero Animations'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SeroMiedoSecondScreen(),
                  ),
                );
              },
              child: Hero(
                  tag: "penta",
                  child: Image.asset("assets/seromiedo.jpeg", width: 100, height: 100, fit: BoxFit.cover),
              ),
            ),
            Text("PORQUE YO SOY PENTA")
          ],
        ),
      ),
    );
  }
}


class SeroMiedoSecondScreen extends StatelessWidget {
  const SeroMiedoSecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sero Miedo Second Screen'),
      ),
      body: Center(
        child: Hero(
          tag: "penta",
          child: Text("Sero Miedo es un penta campeón de la LLA",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blueAccent),
        ),
      ),)
    );
  }
}