import 'package:flutter/material.dart';

class ContentPages extends StatelessWidget {
  const ContentPages({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(color: Colors.white, child: content),
      ),
    );
  }
}

final content = Row(
  children: [
    Expanded(flex: 3, child: infoContainer),
    Expanded(flex: 7, child: imageSection),
  ],
);

final infoContainer = Padding(
  padding: const EdgeInsets.all(24),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      titleSection,
      const SizedBox(height: 16),
      textSection,
      const SizedBox(height: 16),
      reviewSection,
      const SizedBox(height: 16),
      buttonSection,
    ],
  ),
);

final imageSection = Image.asset('assets/pavlova.jpg', fit: BoxFit.cover);

final titleSection = const Text(
  'Strawberry Pavlova',
  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
);
final textSection = const Text(
  'Pavlova is a meringue-based dessert named after the Russian ballerina '
  'Anna Pavlova. It features a crisp crust and soft, light inside, '
  'usually topped with fruit and whipped cream.',
  softWrap: true,
);

final reviewSection = const Row(
  children: [
    Icon(Icons.star),
    Icon(Icons.star),
    Icon(Icons.star),
    Icon(Icons.star),
    Icon(Icons.star),
    SizedBox(width: 4),
    Text('170 Reviews', style: TextStyle(fontWeight: FontWeight.bold)),
  ],
);

final buttonSection = const Padding(
  padding: EdgeInsets.symmetric(vertical: 10),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      Column(
        children: [
          Icon(Icons.local_fire_department, color: Colors.deepOrange),
          SizedBox(height: 6),
          Text('PREP.', style: TextStyle(color: Colors.deepOrange)),
          Text('25 min'),
        ],
      ),
      Column(
        children: [
          Icon(Icons.timer, color: Colors.blue),
          SizedBox(height: 6),
          Text('COOK', style: TextStyle(color: Colors.blue)),
          Text('1 hr'),
        ],
      ),
      Column(
        children: [
          Icon(Icons.restaurant, color: Colors.green),
          SizedBox(height: 6),
          Text('FEEDS', style: TextStyle(color: Colors.green)),
          Text('4-6'),
        ],
      ),
    ],
  ),
);
