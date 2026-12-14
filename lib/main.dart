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

  String get ageLabel => widget.age == 'baby' ? 'BABY 0-4' : widget.age == 'kids' ? 'KIDS 5-9' : widget.age == 'teen' ? 'TEEN 10-17' : 'ADULT 18-40';

  List<Map<String, String>> get lessons {
    if (widget.age == 'baby') return [
      {'t': 'What is a Coin?', 'd': 'Coin is shiny. We put coin in piggy bank. Clink! Saving is fun.'},
      {'t': 'Piggy Bank', 'd': 'When piggy is full, we can buy a toy. We wait. Waiting = saving.'},
      {'t': 'Sharing', 'd': 'We share coins with friend. Sharing makes us happy.'},
    ];
    if (widget.age == 'kids') return [
      {'t': 'Save, Share, Spend', 'd': 'You get R10. Save R5, Share R2, Spend R3. That is smart money.'},
      {'t': 'What is a Bank?', 'd': 'Bank keeps your money safe. Bank gives you a little extra = interest.'},
      {'t': 'Needs vs Wants', 'd': 'Need = food, shoes. Want = toys, sweets. Buy needs first.'},
      {'t': 'Saving Jar', 'd': 'Put R1 every day. In 30 days = R30. Small + small = big.'},
    ];
    if (widget.age == 'teen') return [
      {'t': 'What is a Stock?', 'd': 'Stock = tiny piece of a company like Shoprite. If company grows, your piece grows.'},
      {'t': 'Compound Interest - Magic', 'd': 'R100 grows 10% = R110. Next year 10% of R110 = R121. Money makes money.'},
      {'t': 'Risk', 'd': 'Stocks go up AND down. Never put all money in 1 stock. Spread = Diversify.'},
      {'t': 'ETF', 'd': 'ETF = basket of many stocks in 1. Safer than 1 stock.'},
      {'t': 'Start Early', 'd': 'If you start at 15 with R100/month, you beat someone who starts at 30 with R500/month. Time is superpower.'},
    ];
    return [
      {'t': 'Investing 101', 'd': 'Investing = buying something that grows over time. Stocks, ETFs, property.'},
      {'t': 'ETF vs Stock', 'd': 'Single stock = high risk. ETF = many companies, lower risk. Beginners start with ETF.'},
      {'t': 'Emergency Fund First', 'd': 'Before investing, save 3 months expenses. Then invest money you dont need for 5 years.'},
      {'t': 'Compound Interest', 'd': 'R500/month at 10% for 20 years = ~R379k. You only put R120k. Compound did rest.'},
      {'t': 'Risk Rules', 'd': '1. Never invest borrowed money. 2. Never invest rent money. 3. Diversify. 4. Think long term.'},
      {'t': 'South Africa Basics', 'd': 'In SA: TFSA = Tax Free Savings Account. You can invest R36k/year tax free. Learn about it.'},
    ];
  }

  Widget learnTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(12)), child: Text('💰 KIDVEST - $ageLabel - JARVIS COACH - XP: $xp', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
        const SizedBox(height: 12),
        ...lessons.map((l) => Card(child: ListTile(
          leading: const Icon(Icons.book, color: Colors.green),
          title: Text(l['t']!),
          subtitle: Text(l['d']!),
          trailing: ElevatedButton(onPressed: () => setState(() { xp += 10; }), child: const Text('DONE +10 XP')),
        ))).toList(),
        const Card(child: ListTile(title: Text('Jarvis Tip'), subtitle: Text('Best investor is patient investor. Rich is slow, not fast.'))),
      ]),
    );
  }

  Widget playTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(14),
      child: Column(children: [
        Text('🪙 YOUR COINS: $coins', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const Text('Play to learn. No real money.'),
        const SizedBox(height: 12),
        Card(child: ListTile(title: const Text('QUIZ: You get R10. What is smart?'), subtitle: const Text('A) Spend all B) Save R5 Share R2 Spend R3 C) Lose it'), trailing: ElevatedButton(onPressed: () => setState(() { coins += 20; xp += 10; }), child: const Text('B +20')))),
        Card(child: ListTile(title: const Text('QUIZ: What is a stock?'), subtitle: const Text('A) A sock B) Tiny piece of a company C) A rock'), trailing: ElevatedButton(onPressed: () => setState(() { coins += 20; }), child: const Text('B +20')))),
        Card(child: ListTile(title: const Text('QUIZ: If you save R1 every day for 30 days?'), subtitle: const Text('A) R10 B) R30 C) R100'), trailing: ElevatedButton(onPressed: () => setState(() { coins += 20; }), child: const Text('B +20')))),
        Card(child: ListTile(title: const Text('Piggy Bank Game'), subtitle: Text('Tap to put coin in piggy. Coins: $coins'), trailing: ElevatedButton(onPressed: () => setState(() { coins += 5; }), child: const Text('PUT COIN 🪙')))),
        const SizedBox(height: 10),
        Text('Jarvis says: You earned $coins coins! Saving is a superpower.'),
      ]),
    );
  }

  Widget simulatorTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(12)), child: Text('📈 KIDVEST SIMULATOR - Balance: R$fakeMoney (FAKE)', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
        const SizedBox(height: 10),
        const Text('Buy fake stocks. Learn. No real money lost.'),
        Card(child: ListTile(title: const Text('Shoprite Fake Stock - R120'), subtitle: const Text('Supermarket. People always need food.'), trailing: ElevatedButton(onPressed: () => setState(() { if (fakeMoney >= 120) { fakeMoney -= 120; myStocks.add('Shoprite'); } }), child: const Text('BUY')))),
        Card(child: ListTile(title: const Text('Naspers Fake Stock - R350'), subtitle: const Text('Tech company. Goes up and down fast.'), trailing: ElevatedButton(onPressed: () => setState(() { if (fakeMoney >= 350) { fakeMoney -= 350; myStocks.add('Naspers'); } }), child: const Text('BUY')))),
        Card(child: ListTile(title: const Text('ETF Basket Fake - R100'), subtitle: const Text('Many companies in 1. Safer for beginners.'), trailing: ElevatedButton(onPressed: () => setState(() { if (fakeMoney >= 100) { fakeMoney -= 100; myStocks.add('ETF Basket'); } }), child: const Text('BUY')))),
        Card(child: ListTile(title: const Text('Gold Fake - R200'), subtitle: const Text('Gold is safe when world is scared.'), trailing: ElevatedButton(onPressed: () => setState(() { if (fakeMoney >= 200) { fakeMoney -= 200; myStocks.add('Gold'); } }), child: const Text('BUY')))),
        const SizedBox(height: 10),
        Text('Your Portfolio: ${myStocks.isEmpty ? 'Empty - Buy your first fake stock!' : myStocks.join(', ')}'),
        ElevatedButton(onPressed: () => setState(() { fakeMoney = 10000; myStocks = []; }), child: const Text('RESET SIMULATOR')),
        const Text('Jarvis Coach: Never put all in 1 stock. Try 1 Shoprite + 1 ETF + 1 Gold. That is diversification.'),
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
        ElevatedButton(onPressed: () => setState(() => xp += 10), child: const Text('ASK JARVIS A QUESTION +10 XP')),
        Text('Jarvis XP: $xp - Level: ${xp < 50 ? 'Seed' : xp < 150 ? 'Sprout' : 'Money Tree'} 🌱🌳'),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('💰 KIDVEST - $ageLabel'), backgroundColor: Colors.green),
      body: index == 0 ? learnTab() : index == 1 ? playTab() : index == 2 ? simulatorTab() : coachTab(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index, onTap: (v) => setState(() => index = v), type: BottomNavigationBarType.fixed, selectedItemColor: Colors.green,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Learn'),
          BottomNavigationBarItem(icon: Icon(Icons.games), label: 'Play'),
          BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: 'Simulator'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Jarvis Coach'),
        ],
      ),
    );
  }
}