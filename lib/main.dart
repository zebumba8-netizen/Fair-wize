import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Taxi Fare App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF111111),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> areas = <String>[
    'Hatfield',
    'Centurion',
    'Sunnyside',
    'Mamelodi',
    'Pretoria CBD',
    'Brooklyn',
    'Menlyn',
    'Atteridgeville',
    'Soshanguve',
    'Ga-Rankuwa',
  ];

  String fromArea = 'Hatfield';
  String toArea = 'Centurion';
  String result = 'Pick FROM and TO, then tap CHECK FARE';
  String tip = 'Waiting...';

  final Map<String, int> fares = <String, int>{
    'Hatfield-Centurion': 28,
    'Hatfield-Sunnyside': 15,
    'Hatfield-Mamelodi': 25,
    'Hatfield-Pretoria CBD': 18,
    'Hatfield-Brooklyn': 16,
    'Hatfield-Menlyn': 22,
    'Hatfield-Atteridgeville': 30,
    'Hatfield-Soshanguve': 35,
    'Hatfield-Ga-Rankuwa': 38,
    'Centurion-Sunnyside': 30,
    'Centurion-Mamelodi': 38,
    'Centurion-Pretoria CBD': 25,
    'Centurion-Brooklyn': 28,
    'Centurion-Menlyn': 25,
    'Sunnyside-Mamelodi': 28,
    'Sunnyside-Pretoria CBD': 14,
    'Sunnyside-Brooklyn': 18,
    'Sunnyside-Menlyn': 24,
    'Mamelodi-Pretoria CBD': 22,
    'Pretoria CBD-Brooklyn': 18,
    'Pretoria CBD-Menlyn': 26,
    'Pretoria CBD-Atteridgeville': 24,
    'Pretoria CBD-Soshanguve': 30,
    'Pretoria CBD-Ga-Rankuwa': 32,
    'Brooklyn-Menlyn': 18,
    'Soshanguve-Ga-Rankuwa': 18,
  };

  int getFare(String from, String to) {
    if (from == to) return 0;
    final String key1 = '$from-$to';
    final String key2 = '$to-$from';
    if (fares.containsKey(key1)) return fares[key1]!;
    if (fares.containsKey(key2)) return fares[key2]!;
    final int fromIndex = areas.indexOf(from);
    final int toIndex = areas.indexOf(to);
    final int distance = (fromIndex - toIndex).abs();
    return 15 + (distance * 3);
  }

  void checkFare() {
    if (fromArea == toArea) {
      setState(() {
        result = 'You are already in $fromArea!\nNo taxi needed - walk!';
        tip = '💡 TIP: Save your money for tomorrow.';
      });
      return;
    }

    final int fare = getFare(fromArea, toArea);
    final int withChange = fare + 10;

    setState(() {
      result =
          '🚕 TAXI FARE\n\nFrom: $fromArea\nTo: $toArea\n\nFare: R$fare\n\nCarry: R$withChange (so you get change)\nRank: $fromArea Taxi Rank';
      tip =
          '💡 TIPS:\n\n1. Ask driver before you get in: "How much to $toArea?"\n2. Carry small notes - drivers hate R200 notes\n3. Sit near the door if it is your first time\n4. Keep your phone + bag safe\n5. Leave early - taxis fill up at 7am + 4pm';
    });
  }

  Widget buildDropdown(
      String label, String value, ValueChanged<String?> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(label,
            style: const TextStyle(
                fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: const Color(0xFF222222),
            borderRadius: BorderRadius.circular(10),
          ),
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            dropdownColor: const Color(0xFF222222),
            underline: const SizedBox(),
            items: areas.map<DropdownMenuItem<String>>((String area) {
              return DropdownMenuItem<String>(
                value: area,
                child: Text(area),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ),
        const SizedBox(height: 15),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🚕 Taxi Fare App'),
        backgroundColor: const Color(0xFF111111),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Center(
              child: Text('Pretoria Edition - Know Your Fare Before You Go',
                  style: TextStyle(color: Colors.grey)),
            ),
            const SizedBox(height: 20),
            buildDropdown('FROM:', fromArea, (String? v) {
              if (v != null) setState(() => fromArea = v);
            }),
            buildDropdown('TO:', toArea, (String? v) {
              if (v != null) setState(() => toArea = v);
            }),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: checkFare,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFC107),
                  foregroundColor: Colors.black,
                ),
                child: const Text('CHECK FARE',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF222222),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(result, style: const TextStyle(fontSize: 16)),
            ),
            const SizedBox(height: 15),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A2E),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(tip, style: const TextStyle(fontSize: 15)),
            ),
          ],
        ),
      ),
    );
  }
}