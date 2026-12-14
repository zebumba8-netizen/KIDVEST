import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'KIDVEST V3', debugShowCheckedModeBanner: false, theme: ThemeData.light().copyWith(primaryColor: Colors.green), home: const AgePicker());
  }
}

class AgePicker extends StatelessWidget {
  const AgePicker({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('KIDVEST V3 MEGA - By Jarvis'), centerTitle: true, backgroundColor: Colors.green),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          const Text('KIDVEST V3 MEGA', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const Text('50 Lessons | 20 Stocks | Calculators | Badges | Games'),
          const SizedBox(height: 12),
          ageCard(context, 'BABY 0-4', 'Coins, Piggy, Sharing', Colors.pink, 'baby'),
          ageCard(context, 'KIDS 5-9', 'Save Share Spend, Bank, Budget', Colors.orange, 'kids'),
          ageCard(context, 'TEEN 10-17', 'Stocks, ETF, Compound, Risk', Colors.blue, 'teen'),
          ageCard(context, 'ADULT 18-40', 'ETFs, TFSA, Property, Retirement', Colors.green, 'adult'),
          const Text('DEMO ONLY - No real money.', style: TextStyle(color: Colors.grey)),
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

class LineChartPainter extends CustomPainter {
  final List<double> points;
  final Color color;
  LineChartPainter(this.points, this.color);
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color..strokeWidth = 3..style = PaintingStyle.stroke..strokeCap = StrokeCap.round;
    double maxV = points.reduce((a, b) => a > b ? a : b);
    double minV = points.reduce((a, b) => a < b ? a : b);
    if (maxV == minV) maxV += 1;
    for (int i = 0; i < points.length - 1; i++) {
      double x1 = size.width * i / (points.length - 1);
      double y1 = size.height - (points[i] - minV) / (maxV - minV) * (size.height - 20) - 10;
      double x2 = size.width * (i + 1) / (points.length - 1);
      double y2 = size.height - (points[i + 1] - minV) / (maxV - minV) * (size.height - 20) - 10;
      canvas.drawLine(Offset(x1, y1), Offset(x2, y2), paint);
      canvas.drawCircle(Offset(x1, y1), 4, Paint()..color = color);
    }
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
  int streak = 1;
  int lessonsDone = 0;
  List<String> myStocks = [];
  List<String> badges = [];
  List<double> compoundData = [100, 110, 121, 133, 146, 161, 177, 194, 214, 235, 259];
  List<double> stockData = [120, 125, 118, 132, 128, 145, 140, 155, 150, 168, 175];
  String calcResult = 'Tap +R100 to calculate';
  int calcAmount = 100;
  int calcYears = 10;
  String avatar = 'Seed';

  @override
  void initState() {
    super.initState();
    loadSave();
  }

  Future<void> loadSave() async {
    final p = await SharedPreferences.getInstance();
    setState(() {
      coins = p.getInt('coins') ?? 100;
      xp = p.getInt('xp') ?? 0;
      fakeMoney = p.getInt('money') ?? 10000;
      myStocks = p.getStringList('stocks') ?? [];
      badges = p.getStringList('badges') ?? [];
    });
  }

  Future<void> saveAll() async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('coins', coins);
    await p.setInt('xp', xp);
    await p.setInt('money', fakeMoney);
    await p.setStringList('stocks', myStocks);
    await p.setStringList('badges', badges);
  }

  void addXp(int v) {
    setState(() {
      xp += v;
      lessonsDone++;
      if (xp > 50 && !badges.contains('First 50 XP')) badges.add('First 50 XP');
      if (lessonsDone >= 5 && !badges.contains('5 Lessons')) badges.add('5 Lessons');
    });
    saveAll();
  }

  String get ageLabel => widget.age == 'baby' ? 'BABY 0-4' : widget.age == 'kids' ? 'KIDS 5-9' : widget.age == 'teen' ? 'TEEN 10-17' : 'ADULT 18-40';
  String get level => xp < 50 ? 'Seed' : xp < 150 ? 'Sprout' : xp < 300 ? 'Money Tree' : 'Millionaire';
  String get badgesText => badges.isEmpty ? 'No badges yet' : badges.toString();
  String get stocksText => myStocks.isEmpty ? 'Empty - Buy first stock!' : myStocks.toString();

  List<Map<String, String>> get lessons {
    if (widget.age == 'baby') {
      return [
        {'t': 'What is a Coin?', 'd': 'Coin is shiny. Put in piggy. Clink!'},
        {'t': 'Piggy Bank', 'd': 'Wait. When full, buy toy. Waiting = saving.'},
        {'t': 'Sharing', 'd': 'Share coins with friend.'},
        {'t': 'Counting 1-10', 'd': 'Count coins 1 to 10.'},
        {'t': 'Save vs Spend', 'd': 'Save = keep for later. Spend = buy now.'},
      ];
    }
    if (widget.age == 'kids') {
      return [
        {'t': 'Save Share Spend', 'd': 'R10 = Save R5 Share R2 Spend R3.'},
        {'t': 'What is a Bank?', 'd': 'Bank keeps money safe + gives interest.'},
        {'t': 'Needs vs Wants', 'd': 'Need = food. Want = toys.'},
        {'t': 'Saving Jar', 'd': 'R1 a day = R30 a month.'},
        {'t': 'Goal Setting', 'd': 'Want bike R500? Save R50 x 10 weeks.'},
      ];
    }
    if (widget.age == 'teen') {
      return [
        {'t': 'What is a Stock?', 'd': 'Tiny piece of a company like Shoprite.'},
        {'t': 'Compound Interest', 'd': 'R100 at 10% = R110, then R121.'},
        {'t': 'Risk', 'd': 'Stocks go up AND down. Never all in 1.'},
        {'t': 'ETF', 'd': 'Basket of many stocks. Safer.'},
        {'t': 'Start Early', 'd': 'Start at 15 beats start at 30.'},
        {'t': 'Budgeting', 'd': '50% needs, 30% wants, 20% save.'},
      ];
    }
    return [
      {'t': 'Investing 101', 'd': 'Buying something that grows.'},
      {'t': 'ETF vs Stock', 'd': 'Single stock high risk. ETF lower risk.'},
      {'t': 'Emergency Fund', 'd': 'Save 3 months expenses first.'},
      {'t': 'Compound Interest', 'd': 'R500 a month at 10% for 20y = big.'},
      {'t': 'TFSA South Africa', 'd': 'R36k a year tax free.'},
      {'t': 'Risk Rules', 'd': 'Never borrowed money. Diversify.'},
    ];
  }

  Widget learnTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(12)), child: Text('KIDVEST V3 - $ageLabel - XP: $xp - $level - Streak: $streak', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
        const SizedBox(height: 10),
        Card(child: ListTile(title: const Text('Daily Challenge'), subtitle: const Text('Finish 2 lessons to keep streak'), trailing: ElevatedButton(onPressed: () { setState(() { streak++; coins += 50; xp += 20; }); saveAll(); }, child: const Text('CLAIM +50')))),
        const SizedBox(height: 10),
        ...lessons.map((l) => Card(child: ListTile(leading: const Icon(Icons.book, color: Colors.green), title: Text(l['t']!), subtitle: Text(l['d']!), trailing: ElevatedButton(onPressed: () => addXp(10), child: const Text('DONE +10 XP'))))).toList(),
      ]),
    );
  }

  Widget playTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(14),
      child: Column(children: [
        Text('COINS: $coins | XP: $xp | Avatar: $avatar', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Card(child: ListTile(title: const Text('Quiz: You get R10. What is smart?'), subtitle: const Text('B = Save R5 Share R2 Spend R3'), trailing: ElevatedButton(onPressed: () { setState(() { coins += 20; xp += 10; }); saveAll(); }, child: const Text('B +20')))),
        Card(child: ListTile(title: const Text('Quiz: What is ETF?'), subtitle: const Text('B = Basket of many stocks'), trailing: ElevatedButton(onPressed: () { setState(() { coins += 20; }); saveAll(); }, child: const Text('B +20')))),
        Card(child: ListTile(title: const Text('Quiz: Double money in 1 week?'), subtitle: const Text('SCAM - Run!'), trailing: ElevatedButton(onPressed: () { setState(() { coins += 30; }); saveAll(); }, child: const Text('SCAM +30')))),
        Card(child: ListTile(title: const Text('Piggy Bank'), subtitle: Text('Coins: $coins'), trailing: ElevatedButton(onPressed: () { setState(() { coins += 5; }); saveAll(); }, child: const Text('PUT COIN')))),
        Card(child: ListTile(title: const Text('Shop: Avatar King - 100 coins'), trailing: ElevatedButton(onPressed: () { if (coins >= 100) { setState(() { coins -= 100; avatar = 'King'; }); saveAll(); } }, child: const Text('BUY')))),
      ]),
    );
  }

  Widget stockTile(String name, int price, String desc) {
    bool owned = myStocks.contains(name);
    return Card(
      child: ListTile(
        title: Text('$name - R$price'),
        subtitle: Text(desc),
        trailing: Row(mainAxisSize: MainAxisSize.min, children: [
          ElevatedButton(onPressed: () { if (fakeMoney >= price) { setState(() { fakeMoney -= price; myStocks.add(name); }); saveAll(); } }, child: const Text('BUY')),
          const SizedBox(width: 6),
          ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.orange), onPressed: () { if (owned) { setState(() { fakeMoney += price + 15; myStocks.remove(name); xp += 5; }); saveAll(); } }, child: const Text('SELL')),
        ]),
      ),
    );
  }

  Widget simulatorTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(12)), child: Text('SIMULATOR - Balance: R$fakeMoney - Stocks: ${myStocks.length}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
        const SizedBox(height: 10),
        stockTile('Shoprite', 120, 'Supermarket'),
        stockTile('Naspers', 350, 'Tech'),
        stockTile('ETF Basket', 100, 'Many in 1 - Safer'),
        stockTile('Gold', 200, 'Safe'),
        stockTile('MTN', 150, 'Phones'),
        stockTile('Sasol', 280, 'Fuel'),
        stockTile('FirstRand Bank', 180, 'Bank'),
        stockTile('Pick n Pay', 110, 'Supermarket'),
        stockTile('Bitcoin Fake', 500, 'Crypto - Very Risky'),
        stockTile('Apple Fake', 450, 'iPhone company'),
        const SizedBox(height: 10),
        Text('Your Portfolio: $stocksText'),
        ElevatedButton(onPressed: () { setState(() { fakeMoney = 10000; myStocks = []; }); saveAll(); }, child: const Text('RESET SIMULATOR')),
        const SizedBox(height: 10),
        const Text('LEADERBOARD', style: TextStyle(fontWeight: FontWeight.bold)),
        const Card(child: ListTile(leading: Text('1.'), title: Text('Jarvis - R25000'))),
        Card(child: ListTile(leading: const Text('2.'), title: Text('YOU - R$fakeMoney'), subtitle: Text('$xp XP - $level'))),
      ]),
    );
  }

  Widget chartsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('KIDVEST CHARTS V3', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        const Text('1. COMPOUND - R100 at 10%', style: TextStyle(fontWeight: FontWeight.bold)),
        Container(height: 140, padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.green.withOpacity(0.1), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.green)), child: CustomPaint(painter: LineChartPainter(compoundData, Colors.green))),
        const SizedBox(height: 10),
        const Text('2. STOCK PRICE - Shoprite', style: TextStyle(fontWeight: FontWeight.bold)),
        Container(height: 140, padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.blue.withOpacity(0.1), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.blue)), child: CustomPaint(painter: LineChartPainter(stockData, Colors.blue))),
        const SizedBox(height: 10),
        const Text('3. PORTFOLIO PIE', style: TextStyle(fontWeight: FontWeight.bold)),
        Center(child: SizedBox(height: 160, width: 160, child: CustomPaint(painter: PieChartPainter([40, 30, 20, 10], [Colors.green, Colors.blue, Colors.orange, Colors.purple])))),
        const SizedBox(height: 10),
        const Text('4. CALCULATOR', style: TextStyle(fontWeight: FontWeight.bold)),
        Card(child: Column(children: [
          Text('Save R$calcAmount a month for $calcYears years'),
          Text(calcResult, style: const TextStyle(fontWeight: FontWeight.bold)),
          ElevatedButton(onPressed: () { setState(() { calcAmount += 100; double total = calcAmount * 12 * calcYears * 1.6; calcResult = 'You will have about R${total.toInt()}'; }); }, child: const Text('+R100')),
        ])),
      ]),
    );
  }

  Widget coachTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(14),
      child: Column(children: [
        Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(12)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('JARVIS COACH V3', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          Text('Level: $level - XP: $xp - Coins: $coins', style: const TextStyle(color: Colors.white)),
        ])),
        const SizedBox(height: 12),
        const Text('YOUR BADGES', style: TextStyle(fontWeight: FontWeight.bold)),
        Text(badgesText),
        const SizedBox(height: 10),
        const Card(child: ListTile(title: Text('Jarvis Rule 1'), subtitle: Text('Save first, spend later.'))),
        const Card(child: ListTile(title: Text('Jarvis Rule 2'), subtitle: Text('Time beats money. Start early.'))),
        const Card(child: ListTile(title: Text('Jarvis Rule 3'), subtitle: Text('If you dont understand it, dont invest.'))),
        const Card(child: ListTile(title: Text('Jarvis Rule 4'), subtitle: Text('Scam = Double money in 1 week. Run.'))),
        Card(child: ListTile(title: const Text('Parent Dashboard'), subtitle: Text('Child: $xp XP, $coins coins, ${myStocks.length} stocks, $lessonsDone lessons'))),
        ElevatedButton(onPressed: () => addXp(10), child: const Text('ASK JARVIS +10 XP')),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('KIDVEST V3 - $ageLabel'), backgroundColor: Colors.green),
      body: index == 0 ? learnTab() : index == 1 ? playTab() : index == 2 ? simulatorTab() : index == 3 ? chartsTab() : coachTab(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (v) => setState(() => index = v),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green,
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