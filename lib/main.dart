import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'KIDVEST', debugShowCheckedModeBanner: false, theme: ThemeData.light().copyWith(primaryColor: Colors.green), home: const AgePicker());
  }
}

class AgePicker extends StatelessWidget {
  const AgePicker({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('💰 KIDVEST - By Jarvis'), centerTitle: true, backgroundColor: Colors.green),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          const Text('Welcome to KIDVEST', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const Text('Learn investing at YOUR level. From 2 months to 40 years.'),
          const SizedBox(height: 16),
          ageCard(context, '👶 BABY 0-4', 'Coin goes in piggy bank. Money is for saving.', Colors.pink, 'baby'),
          ageCard(context, '🧒 KIDS 5-9', 'Save, Share, Spend. Learn coins + saving jar.', Colors.orange, 'kids'),
          ageCard(context, '🧑 TEEN 10-17', 'Stocks, Compound Interest, Fake R10000 Simulator.', Colors.blue, 'teen'),
          ageCard(context, '🧑‍💼 ADULT 18-40', 'ETFs, Risk, Portfolio, Real Investing Basics.', Colors.green, 'adult'),
          const SizedBox(height: 12),
          const Text('DEMO ONLY - No real money. Kids learn with fake coins. Parents supervise.', style: TextStyle(color: Colors.grey)),
        ]),
      ),
    );
  }
  Widget ageCard(BuildContext context, String title, String sub, Color c, String age) {
    return Card(
      color: c.withOpacity(0.15),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: c, child: const Icon(Icons.play_arrow, color: Colors.white)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(sub),
        trailing: const Icon(Icons.arrow_forward),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => HomeTabs(age: age))),
      ),
    );
  }
}

// JARVIS CHART PAINTER - Draws charts with code, no images needed
class LineChartPainter extends CustomPainter {
  final List<double> points;
  final Color color;
  LineChartPainter(this.points, this.color);
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color..strokeWidth = 3..style = PaintingStyle.stroke..strokeCap = StrokeCap.round;
    final dotPaint = Paint()..color = color..style = PaintingStyle.fill;
    double maxV = points.reduce((a, b) => a > b ? a : b);
    double minV = points.reduce((a, b) => a < b ? a : b);
    if (maxV == minV) maxV += 1;
    for (int i = 0; i < points.length - 1; i++) {
      double x1 = size.width * i / (points.length - 1);
      double y1 = size.height - (points[i] - minV) / (maxV - minV) * (size.height - 20) - 10;
      double x2 = size.width * (i + 1) / (points.length - 1);
      double y2 = size.height - (points[i + 1] - minV) / (maxV - minV) * (size.height - 20) - 10;
      canvas.drawLine(Offset(x1, y1), Offset(x2, y2), paint);
      canvas.drawCircle(Offset(x1, y1), 4, dotPaint);
    }
    double lastX = size.width;
    double lastY = size.height - (points.last - minV) / (maxV - minV) * (size.height - 20) - 10;
    canvas.drawCircle(Offset(lastX - 2, lastY), 5, dotPaint);
  }
  @override
  bool shouldRepaint(covariant CustomPainter old) => true;
}

class PieChartPainter extends CustomPainter {
  final List<double> values;
  final List<Color> colors;
  PieChartPainter(this.values, this.colors);
  @override
  void paint(Canvas canvas, Size size) {
    double total = values.reduce((a, b) => a + b);
    double start = -90 * 3.14159 / 180;
    Rect rect = Rect.fromCircle(center: Offset(size.width / 2, size.height / 2), radius: size.width / 2 - 5);
    for (int i = 0; i < values.length; i++) {
      double sweep = values[i] / total * 360 * 3.14159 / 180;
      canvas.drawArc(rect, start, sweep, true, Paint()..color = colors[i]..style = PaintingStyle.fill);
      start += sweep;
    }
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), size.width / 4, Paint()..color = Colors.white);
  }
  @override
  bool shouldRepaint(covariant CustomPainter old) => true;
}

class HomeTabs extends StatefulWidget {
  final String age;
  const HomeTabs({super.key, required this.age});
  @override
  State<HomeTabs> createState() => _HomeTabsState();
}

class _HomeTabsState extends State<HomeTabs> {
  int index = 0;
  int coins = 100;
  int fakeMoney = 10000;
  int xp = 0;
  List<String> myStocks = [];
  // Chart data - Jarvis: Fake data to teach
  List<double> compoundData = [100, 110, 121, 133, 146, 161, 177, 194, 214, 235, 259];
  List<double> stockData = [120, 125, 118, 132, 128, 145, 140, 155, 150, 168, 175];

  String get ageLabel => widget.age == 'baby' ? 'BABY 0-4' : widget.age == 'kids' ? 'KIDS 5-9' : widget.age == 'teen' ? 'TEEN 10-17' : 'ADULT 18-40';

  List<Map<String, String>> get lessons {
    if (widget.age == 'baby') return [
      {'t': 'What is a Coin?', 'd': 'Coin is shiny. We put coin in piggy bank. Clink! Saving is fun.'},
      {'t': 'Piggy Bank', 'd': 'When piggy is full, we can buy a toy. We wait. Waiting = saving.'},
    ];
    if (widget.age == 'kids') return [
      {'t': 'Save, Share, Spend', 'd': 'You get R10. Save R5, Share R2, Spend R3. That is smart money.'},
      {'t': 'What is a Bank?', 'd': 'Bank keeps your money safe. Bank gives you a little extra = interest.'},
      {'t': 'Needs vs Wants', 'd': 'Need = food, shoes. Want = toys, sweets. Buy needs first.'},
    ];
    if (widget.age == 'teen') return [
      {'t': 'What is a Stock?', 'd': 'Stock = tiny piece of a company like Shoprite. If company grows, your piece grows.'},
      {'t': 'Compound Interest - Magic', 'd': 'R100 grows 10% = R110. Next year 10% of R110 = R121. Money makes money.'},
      {'t': 'Risk', 'd': 'Stocks go up AND down. Never put all money in 1 stock. Spread = Diversify.'},
      {'t': 'ETF', 'd': 'ETF = basket of many stocks in 1. Safer than 1 stock.'},
    ];
    return [
      {'t': 'Investing 101', 'd': 'Investing = buying something that grows over time. Stocks, ETFs, property.'},
      {'t': 'ETF vs Stock', 'd': 'Single stock = high risk. ETF = many companies, lower risk. Beginners start with ETF.'},
      {'t': 'Emergency Fund First', 'd': 'Before investing, save 3 months expenses. Then invest money you dont need for 5 years.'},
      {'t': 'Compound Interest', 'd': 'R500/month at 10% for 20 years = ~R379k. You only put R120k. Compound did rest.'},
    ];
  }

  Widget learnTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(12)), child: Text('💰 KIDVEST - $ageLabel - JARVIS COACH - XP: $xp', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
        const SizedBox(height: 12),
        ...lessons.map((l) => Card(child: ListTile(leading: const Icon(Icons.book, color: Colors.green), title: Text(l['t']!), subtitle: Text(l['d']!), trailing: ElevatedButton(onPressed: () => setState(() { xp += 10; }), child: const Text('DONE +10 XP'))))).toList(),
        const Card(child: ListTile(title: Text('Jarvis Tip'), subtitle: Text('Best investor is patient investor. Rich is slow, not fast.'))),
      ]),
    );
  }

  Widget playTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(14),
      child: Column(children: [
        Text('🪙 YOUR COINS: $coins', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Card(child: ListTile(title: const Text('QUIZ: You get R10. What is smart?'), subtitle: const Text('A) Spend all B) Save R5 Share R2 Spend R3 C) Lose it'), trailing: ElevatedButton(onPressed: () => setState(() { coins += 20; xp += 10; }), child: const Text('B +20')))),
        Card(child: ListTile(title: const Text('Piggy Bank Game'), subtitle: Text('Coins: $coins'), trailing: ElevatedButton(onPressed: () => setState(() { coins += 5; }), child: const Text('PUT COIN 🪙')))),
      ]),
    );
  }

  Widget simulatorTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(12)), child: Text('📈 KIDVEST SIMULATOR - Balance: R$fakeMoney (FAKE)', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
        const SizedBox(height: 10),
        Card(child: ListTile(title: const Text('Shoprite Fake Stock - R120'), subtitle: const Text('Supermarket. People always need food.'), trailing: ElevatedButton(onPressed: () => setState(() { if (fakeMoney >= 120) { fakeMoney -= 120; myStocks.add('Shoprite'); } }), child: const Text('BUY')))),
        Card(child: ListTile(title: const Text('Naspers Fake Stock - R350'), subtitle: const Text('Tech company. Goes up and down fast.'), trailing: ElevatedButton(onPressed: () => setState(() { if (fakeMoney >= 350) { fakeMoney -= 350; myStocks.add('Naspers'); } }), child: const Text('BUY')))),
        Card(child: ListTile(title: const Text('ETF Basket Fake - R100'), subtitle: const Text('Many companies in 1. Safer for beginners.'), trailing: ElevatedButton(onPressed: () => setState(() { if (fakeMoney >= 100) { fakeMoney -= 100; myStocks.add('ETF Basket'); } }), child: const Text('BUY')))),
        Card(child: ListTile(title: const Text('Gold Fake - R200'), subtitle: const Text('Gold is safe when world is scared.'), trailing: ElevatedButton(onPressed: () => setState(() { if (fakeMoney >= 200) { fakeMoney -= 200; myStocks.add('Gold'); } }), child: const Text('BUY')))),
        const SizedBox(height: 10),
        Text('Your Portfolio: ${myStocks.isEmpty ? 'Empty - Buy your first fake stock!' : myStocks.join(', ')}'),
        ElevatedButton(onPressed: () => setState(() { fakeMoney = 10000; myStocks = []; }), child: const Text('RESET SIMULATOR')),
      ]),
    );
  }

  Widget chartsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('📊 KIDVEST CHARTS', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const Text('Charts drawn by Jarvis. No internet needed.'),
        const SizedBox(height: 14),
        const Text('1. COMPOUND INTEREST CHART', style: TextStyle(fontWeight: FontWeight.bold)),
        const Text('R100 at 10% per year. Year 1 = R110, Year 10 = R259. Money makes money!'),
        Container(height: 160, width: double.infinity, padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.green.withOpacity(0.1), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.green)), child: CustomPaint(painter: LineChartPainter(compoundData, Colors.green))),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [Text('Year 1'), Text('Year 5'), Text('Year 10')]),
        const SizedBox(height: 16),
        const Text('2. STOCK PRICE CHART - Shoprite Fake', style: TextStyle(fontWeight: FontWeight.bold)),
        const Text('Stocks go UP and DOWN. That is normal. Don\'t panic when it dips.'),
        Container(height: 160, width: double.infinity, padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.blue.withOpacity(0.1), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.blue)), child: CustomPaint(painter: LineChartPainter(stockData, Colors.blue))),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [Text('Jan'), Text('Jun'), Text('Dec')]),
        const SizedBox(height: 16),
        const Text('3. YOUR PORTFOLIO PIE CHART', style: TextStyle(fontWeight: FontWeight.bold)),
        const Text('Good portfolio = not all in 1 place.'),
        Center(child: SizedBox(height: 180, width: 180, child: CustomPaint(painter: PieChartPainter([40, 30, 20, 10], [Colors.green, Colors.blue, Colors.orange, Colors.purple])))),
        const SizedBox(height: 8),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: const [Icon(Icons.circle, color: Colors.green, size: 12), Text(' ETF 40%  '), Icon(Icons.circle, color: Colors.blue, size: 12), Text(' Shoprite 30%')]),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: const [Icon(Icons.circle, color: Colors.orange, size: 12), Text(' Gold 20%  '), Icon(Icons.circle, color: Colors.purple, size: 12), Text(' Cash 10%')]),
        const SizedBox(height: 16),
        const Card(child: ListTile(title: Text('Jarvis Explains Charts'), subtitle: Text('If line goes UP, your money grows. If it dips, WAIT. Don\'t sell in panic. Long term wins.'))),
        ElevatedButton(onPressed: () => setState(() { xp += 10; stockData.add(150 + (xp % 50)); }), child: const Text('UPDATE CHART +10 XP')),
      ]),
    );
  }

  Widget coachTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(14),
      child: Column(children: [
        Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(12)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('🧑‍🏫 JARVIS COACH', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)), Text('I teach you like a friend, not a textbook.', style: TextStyle(color: Colors.white))])),
        const SizedBox(height: 12),
        const Card(child: ListTile(title: Text('Jarvis Rule 1'), subtitle: Text('Save first, spend later. Pay yourself first.'))),
        const Card(child: ListTile(title: Text('Jarvis Rule 2'), subtitle: Text('Time beats money. Start early, even with R10.'))),
        const Card(child: ListTile(title: Text('Jarvis Rule 3'), subtitle: Text('If you dont understand it, dont invest in it.'))),
        const Card(child: ListTile(title: Text('Jarvis Rule 4'), subtitle: Text('Scam check: If someone says "double your money in 1 week", RUN. Its a scam.'))),
        Text('Jarvis XP: $xp - Level: ${xp < 50 ? 'Seed' : xp < 150 ? 'Sprout' : 'Money Tree'} 🌱🌳'),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('💰 KIDVEST - $ageLabel'), backgroundColor: Colors.green),
      body: index == 0 ? learnTab() : index == 1 ? playTab() : index == 2 ? simulatorTab() : index == 3 ? chartsTab() : coachTab(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index, onTap: (v) => setState(() => index = v), type: BottomNavigationBarType.fixed, selectedItemColor: Colors.green,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Learn'),
          BottomNavigationBarItem(icon: Icon(Icons.games), label: 'Play'),
          BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: 'Simulator'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Charts'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Coach'),
        ],
      ),
    );
  }
}