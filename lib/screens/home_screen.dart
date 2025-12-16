import 'package:flip_card_view/widgets/flip_card/flip_card_widget.dart';
import 'package:flip_card_view/widgets/flip_card/flip_direcation.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget card(Color color, String text) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Flip Card – All Directions")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            children: [

              /// RIGHT
              Row(
                children: [
                  SizedBox(
                    height: 200,
                    width: 150,
                    child: FlipCardWidget(
                      axis: FlipAxis.horizontal,
                      side: FlipSide.forward,
                      front: card(Colors.orange, "RIGHT"),
                      back: card(Colors.blue, "LEFT"),
                    ),
                  ),
                  SizedBox(width: 10),
                  SizedBox(
                    height: 200,
                    width: 150,
                    child: FlipCardWidget(
                      axis: FlipAxis.horizontal,
                      side: FlipSide.reverse,
                      front: card(Colors.green, "LEFT"),
                      back: card(Colors.blue, "RIGHT"),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              /// BOTTOM
              Row(
                children: [
                  SizedBox(
                    height: 200,
                    width: 150,
                    child: FlipCardWidget(
                      axis: FlipAxis.vertical,
                      side: FlipSide.forward,
                      front: card(Colors.purple, "BOTTOM"),
                      back: card(Colors.blue, "TOP"),
                    ),
                  ),
                  SizedBox(width: 10),
                  SizedBox(
                    height: 200,
                    width: 150,
                    child: FlipCardWidget(
                      axis: FlipAxis.vertical,
                      side: FlipSide.reverse,
                      front: card(Colors.red, "TOP"),
                      back: card(Colors.blue, "BOTTOM"),
                    ),
                  ),
                ],
              ),



            ],
          ),
        ),
      ),
    );
  }
}
