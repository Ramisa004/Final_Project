import 'package:flutter/material.dart';

class TasbihPage extends StatefulWidget {
  const TasbihPage({super.key});

  @override
  State<TasbihPage> createState() => _TasbihPageState();
}

class _TasbihPageState extends State<TasbihPage> {
  int count = 0;
  int limit = 33;

  final List<String> tasbihs = [
    'SubhanAllah',
    'Alhamdulillah',
    'Astaghfirullah',
    'La ilaha illa anta\nsubhanaka inni kuntu minaz-zalimin',
  ];

  int selectedIndex = 0;

  void increment() {
    setState(() {
      if (count < limit) {
        count++;
      }
    });
  }

  void reset() {
    setState(() {
      count = 0;
    });
  }

  void setLimit(int newLimit) {
    setState(() {
      limit = newLimit;
      count = 0;
    });
  }

  void selectTasbih(int index) {
    setState(() {
      selectedIndex = index;
      count = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tasbih'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Tasbih Name
            Text(
              tasbihs[selectedIndex],
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            // Counter
            Text(
              '$count / $limit',
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),

            const SizedBox(height: 30),

            // + Button
            ElevatedButton(
              onPressed: increment,
              style: ElevatedButton.styleFrom(
                shape: const CircleBorder(),
                padding: const EdgeInsets.all(40),
              ),
              child: const Text(
                '+',
                style: TextStyle(fontSize: 32),
              ),
            ),

            const SizedBox(height: 20),

            // Limit Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => setLimit(33),
                  child: const Text('33'),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () => setLimit(99),
                  child: const Text('99'),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: reset,
                  child: const Text('Reset'),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Tasbih Selector
            Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: List.generate(tasbihs.length, (index) {
                return ChoiceChip(
                  label: Text(tasbihs[index]),
                  selected: selectedIndex == index,
                  onSelected: (_) => selectTasbih(index),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
