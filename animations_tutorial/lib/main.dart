import 'package:animations_tutorial/hero_animations.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage>
    with SingleTickerProviderStateMixin {
  int _counter = 50;
  late AnimationController controller;
  late Animation<double> animation;
  static final Tween<double> tween = Tween<double>(begin: 0, end: 200);

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
        duration: const Duration(milliseconds: 2000), vsync: this);
    animation = Tween<double>(begin: 0, end: 100).animate(controller)
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          controller.reverse();
        } else if (status == AnimationStatus.dismissed) {
          controller.forward();
        }
      })
      ..addListener(() {
        //print("frame asked");
      });
    controller.forward();
  }

  void _incrementCounter() {
    setState(() {
      if (_counter == 200) {
        _counter = 100;
        return;
      }
      _counter += 50;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            AnimatedBuilder(
                animation: animation,
                child: const FlutterLogo(),
                builder: (context, child) {
                  return Container(
                    color: Colors.pinkAccent,
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    height: animation.value,
                    width: animation.value,
                    child: child,
                  );
                }),
            AnimatedLogo(animation: animation),
            AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              height: _counter.toDouble(),
              width: _counter.toDouble(),
              color: Colors.blueAccent,
              child: const FlutterLogo(),
            ),
            TweenAnimationBuilder(
                tween: tween,
                duration: const Duration(milliseconds: 500),
                builder: (context, value, child) {
                  return Container(
                    color: Colors.greenAccent,
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    height: value,
                    width: value,
                    child: child,
                  );
                },
                child: const Text("hola como estas")),
            ElevatedButton(
                onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const HeroAnimationsWidget())),
                child: const Text("Click Me")),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}

class AnimatedLogo extends AnimatedWidget {
  const AnimatedLogo({super.key, required Animation<double> animation})
      : super(listenable: animation);

  @override
  Widget build(BuildContext context) {
    final animation = listenable as Animation<double>;
    return Center(
      child: Container(
        color: Colors.amber,
        margin: const EdgeInsets.symmetric(vertical: 10),
        height: animation.value,
        width: animation.value,
        child: const FlutterLogo(),
      ),
    );
  }
}
