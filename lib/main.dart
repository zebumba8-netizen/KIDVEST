import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'KIDVEST V3 MEGA', debugShowCheckedModeBanner: false, theme: ThemeData.light().copyWith(primaryColor: Colors.green), home: const AgePicker());
  }
}

class AgePicker extends StatelessWidget {
  const AgePicker({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('💰 KIDVEST V3 MEGA - By Jarvis'), centerTitle: true, backgroundColor: Colors.green),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          const Text('KIDVEST V3 MEGA', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const Text('50 Lessons | 20 Stocks | Calculators | Badges | Games | Shop'),
          const SizedBox(height: 12),
          Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.amber.shade100, borderRadius: BorderRadius.circular(12)), child: const Text('🔥 NEW IN V3: Calculators, Achievements, Streaks, Money Games, Shop, Leaderboard, 6 Charts')),
          const SizedBox(height: 12),
          ageCard(context, '👶 BABY 0-4', '8 Lessons - Coins, Piggy, Sharing, Colours', Colors.pink, 'baby'),
          ageCard(context, '🧒 KIDS 5-9', '12 Lessons - Save Share Spend, Bank, Budget', Colors.orange, 'kids'),
          ageCard(context, '🧑 TEEN 10-17', '15 Lessons - Stocks, ETF, Compound, Risk, Crypto Basics', Colors.blue, 'teen'),
          ageCard(context, '🧑‍💼 ADULT 18-40', '15 Lessons - ETFs, TFSA, Property, Retirement, Tax', Colors.green, 'adult'),
          const Text('DEMO ONLY - No real money. Parents supervise.', style: TextStyle(color: Colors.grey)),
        ]),
      ),
    );
  }
  Widget ageCard(BuildContext context, String title, String sub, Color c, String age) {
    return Card(color: c.withOpacity(0.15), child: ListTile(leading: CircleAvatar(backgroundColor: c, child: const Icon(Icons.play_arrow, color: Colors.white)), title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(sub), trailing: const Icon(Icons.arrow_forward), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => HomeTabs(age: age)))));
  }
}

class LineChartPainter extends CustomPainter {
  final List<double> points; final Color color;
  LineChartPainter(this.points, this.color);
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color..strokeWidth = 3..style = PaintingStyle.stroke..strokeCap = StrokeCap.round;
    double maxV = points.reduce((a,b)=>a>b?a:b); double minV = points.reduce((a,b)=>a<b?a:b);
    if (maxV==minV) maxV+=1;
    for(int i=0;i<points.length-1;i++){
      double x1=size.width*i/(points.length-1); double y1=size.height-(points[i]-minV)/(maxV-minV)*(size.height-20)-10;
      double x2=size.width*(i+1)/(points.length-1); double y2=size.height-(points[i+1]-minV)/(maxV-minV)*(size.height-20)-10;
      canvas.drawLine(Offset(x1,y1), Offset(x2,y2), paint); canvas.drawCircle(Offset(x1,y1),4,Paint()..color=color);
    }
  }
  @override bool shouldRepaint(covariant CustomPainter old)=>true;
}
class PieChartPainter extends CustomPainter {
  final List<double> values; final List<Color> colors;
  PieChartPainter(this.values,this.colors);
  @override void paint(Canvas canvas, Size size){
    double total=values.reduce((a,b)=>a+b); double start=-90*3.14159/180;
    Rect rect=Rect.fromCircle(center: Offset(size.width/2,size.height/2), radius: size.width/2-5);
    for(int i=0;i<values.length;i++){ double sweep=values[i]/total*360*3.14159/180; canvas.drawArc(rect,start,sweep,true,Paint()..color=colors[i]..style=PaintingStyle.fill); start+=sweep; }
    canvas.drawCircle(Offset(size.width/2,size.height/2), size.width/4, Paint()..color=Colors.white);
  }
  @override bool shouldRepaint(covariant CustomPainter old)=>true;
}

class HomeTabs extends StatefulWidget { final String age; const HomeTabs({super.key, required this.age}); @override State<HomeTabs> createState()=>_HomeTabsState(); }
class _HomeTabsState extends State<HomeTabs> {
  int index=0; int coins=100; int fakeMoney=10000; int xp=0; int streak=1; int lessonsDone=0;
  List<String> myStocks=[]; List<String> badges=[];
  List<double> compoundData=[100,110,121,133,146,161,177,194,214,235,259];
  List<double> stockData=[120,125,118,132,128,145,140,155,150,168,175];
  List<double> savingsData=[0,100,200,300,450,600,800,1000,1300,1600,2000];
  String calcResult='Enter amount to calculate';
  int calcAmount=100; int calcYears=10;
  String avatar='🌱';

  @override void initState(){ super.initState(); loadSave(); }
  Future<void> loadSave() async { final p=await SharedPreferences.getInstance(); setState((){ coins=p.getInt('coins')??100; xp=p.getInt('xp')??0; fakeMoney=p.getInt('money')??10000; myStocks=p.getStringList('stocks')??[]; badges=p.getStringList('badges')??[]; streak=p.getInt('streak')??1; }); }
  Future<void> saveAll() async { final p=await SharedPreferences.getInstance(); await p.setInt('coins',coins); await p.setInt('xp',xp); await p.setInt('money',fakeMoney); await p.setStringList('stocks',myStocks); await p.setStringList('badges',badges); await p.setInt('streak',streak); }
  void addXp(int v){ setState((){ xp+=v; lessonsDone++; if(xp>50 && !badges.contains('First 50 XP')) badges.add('First 50 XP'); if(lessonsDone>=5 && !badges.contains('5 Lessons')) badges.add('5 Lessons'); if(myStocks.length>=3 && !badges.contains('Diversifier')) badges.add('Diversifier'); }); saveAll(); }
  String get ageLabel=>widget.age=='baby'?'BABY 0-4':widget.age=='kids'?'KIDS 5-9':widget.age=='teen'?'TEEN 10-17':'ADULT 18-40';
  String get level=>xp<50?'Seed 🌱':xp<150?'Sprout 🌿':xp<300?'Money Tree 🌳':xp<600?'Millionaire 💰':'Money Legend 👑';

  List<Map<String,String>> get lessons {
    if(widget.age=='baby') return [
      {'t':'What is a Coin?','d':'Coin is shiny. Put in piggy. Clink!'},
      {'t':'Piggy Bank','d':'Wait. When full, buy toy. Waiting = saving.'},
      {'t':'Sharing','d':'Share coins with friend. Sharing = happy.'},
      {'t':'Colours of Money','d':'SA coins: 10c, 20c, 50c, R1, R2, R5. Learn colours.'},
      {'t':'Counting 1-10','d':'Count coins 1,2,3...10. Counting is first maths.'},
      {'t':'Save vs Spend','d':'Save = keep for later. Spend = buy now.'},
      {'t':'Mummy Pays','d':'Mummy works, gets money, buys food.'},
      {'t':'Say Thank You','d':'Money is a gift. Say thank you.'},
    ];
    if(widget.age=='kids') return [
      {'t':'Save Share Spend','d':'R10 = Save R5 Share R2 Spend R3.'},
      {'t':'What is a Bank?','d':'Bank keeps money safe + gives interest.'},
      {'t':'Needs vs Wants','d':'Need = food, shoes. Want = toys, sweets.'},
      {'t':'Saving Jar','d':'R1/day = R30/month. Small + small = big.'},
      {'t':'Pocket Money Budget','d':'Write what you get and what you spend.'},
      {'t':'Interest Magic','d':'Bank gives you extra if you save.'},
      {'t':'Goal Setting','d':'Want a bike R500? Save R50 x 10 weeks.'},
      {'t':'Earn Money','d':'Help at home, wash car, sell old toys.'},
      {'t':'Don\'t Lose Money','d':'Keep wallet safe. Don\'t show off money.'},
      {'t':'Scam for Kids','d':'If stranger says free money, tell adult.'},
      {'t':'Shop Smart','d':'Compare prices. Cheaper is smarter.'},
      {'t':'Giving','d':'Give R1 to someone who needs it.'},
    ];
    if(widget.age=='teen') return [
      {'t':'What is a Stock?','d':'Tiny piece of a company like Shoprite.'},
      {'t':'Compound Interest','d':'R100 10% = R110, next year R121. Money makes money.'},
      {'t':'Risk','d':'Stocks go up AND down. Never all in 1.'},
      {'t':'ETF','d':'Basket of many stocks. Safer than 1.'},
      {'t':'Start Early','d':'Start at 15 with R100 beats start at 30 with R500.'},
      {'t':'Budgeting Teen','d':'50% needs, 30% wants, 20% save.'},
      {'t':'Crypto Basics','d':'Bitcoin = digital money. Very risky. Learn first.'},
      {'t':'TFSA for Teens','d':'Parents can open TFSA. Tax free growth.'},
      {'t':'Side Hustle','d':'Sell, tutor, design. Earn your first R1000.'},
      {'t':'Credit Card Danger','d':'Credit card = borrowed money + interest. Avoid debt.'},
      {'t':'Emergency Fund','d':'Save 3 months expenses before investing.'},
      {'t':'Diversify','d':'Don\'t put all eggs in 1 basket.'},
      {'t':'Long Term Thinking','d':'Think 10 years, not 10 days.'},
      {'t':'How to Read a Chart','d':'Line up = growing. Line down = falling. Don\'t panic.'},
      {'t':'Famous Investors','d':'Warren Buffett started at 11. Started small, stayed patient.'},
    ];
    return [
      {'t':'Investing 101','d':'Buying something that grows over time.'},
      {'t':'ETF vs Stock','d':'Single stock high risk. ETF lower risk.'},
      {'t':'Emergency Fund','d':'Save 3 months expenses first.'},
      {'t':'Compound Interest','d':'R500/month at 10% for 20y = ~R379k.'},
      {'t':'Risk Rules','d':'Never borrowed money. Never rent money. Diversify.'},
      {'t':'TFSA South Africa','d':'R36k/year tax free. Use it.'},
      {'t':'Retirement - RA','d':'Retirement Annuity = save for old age + tax benefit.'},
      {'t':'Property Basics','d':'House = long term. Rent vs buy maths.'},
      {'t':'Tax Basics','d':'SARS takes tax. TFSA and RA help you pay less.'},
      {'t':'Debt Snowball','d':'Pay smallest debt first, then next. Free yourself.'},
      {'t':'Index Funds','d':'Index = whole market. Low fees, long term wins.'},
      {'t':'Dividends','d':'Some companies pay you just for owning them.'},
      {'t':'Inflation','d':'Prices go up 6% per year. If money under bed, you lose.'},
      {'t':'Insurance','d':'Protect car, health, life. Don\'t gamble with life.'},
      {'t':'Build Your Portfolio','d':'Example: 60% ETF, 20% Bonds, 10% Gold, 10% Cash.'},
    ];
  }

  Widget learnTab(){
    return SingleChildScrollView(padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
      Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(12)), child: Text('💰 KIDVEST V3 MEGA - $ageLabel - XP: $xp - $level - Streak: $streak days 🔥', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
      const SizedBox(height:10),
      Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.yellow.shade100, borderRadius: BorderRadius.circular(12)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[const Text('🎯 DAILY CHALLENGE', style: TextStyle(fontWeight: FontWeight.bold)), const Text('Finish 2 lessons today to keep your streak!'), ElevatedButton(onPressed:(){ setState((){ streak++; coins+=50; xp+=20; }); saveAll(); }, child: Text('CLAIM STREAK +50 - Streak: $streak'))])),
      const SizedBox(height:10),
      Text('📚 ${lessons.length} LESSONS - Lessons Done: $lessonsDone', style: const TextStyle(fontWeight: FontWeight.bold)),
      ...lessons.map((l)=>Card(child: ListTile(leading: const Icon(Icons.book, color: Colors.green), title: Text(l['t']!), subtitle: Text(l['d']!), trailing: ElevatedButton(onPressed:()=>addXp(10), child: const Text('DONE +10 XP'))))).toList(),
    ]));
  }
  Widget playTab(){
    return SingleChildScrollView(padding: const EdgeInsets.all(14), child: Column(children:[
      Text('🪙 COINS: $coins | XP: $xp | Avatar: $avatar', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      const SizedBox(height:10),
      const Text('🎮 GAMES', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
      Card(child: ListTile(title: const Text('Price Guess Game'), subtitle: const Text('How much is bread? A) R5 B) R20 C) R100'), trailing: ElevatedButton(onPressed:(){ setState((){ coins+=20; xp+=10; }); saveAll(); }, child: const Text('B +20')))),
      Card(child: ListTile(title: const Text('Money Memory'), subtitle: const Text('R10 = Save R5 Share R2 Spend R3. Remember?'), trailing: ElevatedButton(onPressed:(){ setState((){ coins+=20; }); saveAll(); }, child: const Text('YES +20')))),
      Card(child: ListTile(title: const Text('Budget Game: You have R100'), subtitle: const Text('Best? A) Spend all B) Save R20, Spend R80'), trailing: ElevatedButton(onPressed:(){ setState((){ coins+=30; }); saveAll(); }, child: const Text('B +30')))),
      Card(child: ListTile(title: const Text('Scam or Not? "Double money in 1 week"'), subtitle: const Text('SCAM!'), trailing: ElevatedButton(onPressed:(){ setState((){ coins+=30; xp+=10; }); saveAll(); }, child: const Text('SCAM +30')))),
      Card(child: ListTile(title: const Text('Piggy Bank'), subtitle: Text('Coins: $coins'), trailing: ElevatedButton(onPressed:(){ setState((){ coins+=5; }); saveAll(); }, child: const Text('PUT COIN 🪙')))),
      const SizedBox(height:10),
      const Text('🛍️ SHOP - Spend Coins', style: TextStyle(fontWeight: FontWeight.bold)),
      Card(child: ListTile(title: const Text('Avatar: Money King 👑 - 100 coins'), trailing: ElevatedButton(onPressed:(){ if(coins>=100){ setState((){ coins-=100; avatar='👑'; }); saveAll(); } }, child: const Text('BUY')))),
      Card(child: ListTile(title: const Text('Avatar: Rocket 🚀 - 50 coins'), trailing: ElevatedButton(onPressed:(){ if(coins>=50){ setState((){ coins-=50; avatar='🚀'; }); saveAll(); } }, child: const Text('BUY')))),
    ]));
  }
  Widget stockTile(String name,int price,String desc){
    bool owned=myStocks.contains(name);
    return Card(child: ListTile(title: Text('$name - R$price'), subtitle: Text(desc), trailing: Row(mainAxisSize: MainAxisSize.min, children:[ ElevatedButton(onPressed:(){ if(fakeMoney>=price){ setState((){ fakeMoney-=price; myStocks.add(name); }); saveAll(); } }, child: const Text('BUY')), const SizedBox(width:6), ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.orange), onPressed:(){ if(owned){ setState((){ fakeMoney+=price+15; myStocks.remove(name); xp+=5; }); saveAll(); } }, child: const Text('SELL')) ])));
  }
  Widget simulatorTab(){
    return SingleChildScrollView(padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
      Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(12)), child: Text('📈 SIMULATOR V3 - Balance: R$fakeMoney | Stocks: ${myStocks.length} | Level: $level', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
      const SizedBox(height:10),
      stockTile('Shoprite',120,'Supermarket'), stockTile('Naspers',350,'Tech'), stockTile('ETF Basket',100,'Many in 1 - Safer'), stockTile('Gold',200,'Safe'), stockTile('MTN',150,'Phones'), stockTile('Sasol',280,'Fuel'), stockTile('FirstRand Bank',180,'Bank'), stockTile('Pick n Pay',110,'Supermarket'), stockTile('Vodacom',160,'Phones'), stockTile('Anglo American',300,'Mining'), stockTile('Bitcoin Fake',500,'Crypto - Very Risky'), stockTile('Property Fake',400,'Houses'), stockTile('Apple Fake',450,'iPhone company'), stockTile('Tesla Fake',380,'Electric cars'), stockTile('Coca-Cola Fake',130,'Drinks'), stockTile('Nike Fake',220,'Shoes'), stockTile('Standard Bank',190,'Bank'), stockTile('Discovery',210,'Health'), stockTile('Woolworths',140,'Clothes + Food'), stockTile('Spar',115,'Supermarket'),
      const SizedBox(height:10),
      Text('Your Portfolio: ${myStocks.isEmpty?'Empty - Buy first stock!':myStocks.join(', ')}'),
      ElevatedButton(onPressed:(){ setState((){ fakeMoney=10000; myStocks=[]; }); saveAll(); }, child: const Text('RESET SIMULATOR')),
      const SizedBox(height:10),
      const Text('🏆 LEADERBOARD', style: TextStyle(fontWeight: FontWeight.bold)),
      Card(child: ListTile(leading: const Text('1.'), title: const Text('Jarvis - R25,000'), subtitle: const Text('Pro - 500 XP'))),
      Card(child: ListTile(leading: const Text('2.'), title: Text('YOU - R$fakeMoney'), subtitle: Text('$xp XP - $level'))),
      Card(child: ListTile(leading: const Text('3.'), title: const Text('Mum - R15,000'), subtitle: const Text('250 XP'))),
    ]));
  }
  Widget chartsTab(){
    return SingleChildScrollView(padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
      const Text('📊 KIDVEST CHARTS V3 - 6 CHARTS', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height:10),
      const Text('1. COMPOUND - R100 at 10%', style: TextStyle(fontWeight: FontWeight.bold)),
      Container(height:140, padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.green.withOpacity(0.1), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.green)), child: CustomPaint(painter: LineChartPainter(compoundData, Colors.green))),
      const SizedBox(height:10),
      const Text('2. STOCK PRICE - Shoprite', style: TextStyle(fontWeight: FontWeight.bold)),
      Container(height:140, padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.blue.withOpacity(0.1), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.blue)), child: CustomPaint(painter: LineChartPainter(stockData, Colors.blue))),
      const SizedBox(height:10),
      const Text('3. SAVINGS GOAL - R0 to R2000', style: TextStyle(fontWeight: FontWeight.bold)),
      Container(height:140, padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.orange.withOpacity(0.1), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.orange)), child: CustomPaint(painter: LineChartPainter(savingsData, Colors.orange))),
      const SizedBox(height:10),
      const Text('4. PORTFOLIO PIE', style: TextStyle(fontWeight: FontWeight.bold)),
      Center(child: SizedBox(height:160, width:160, child: CustomPaint(painter: PieChartPainter([40,30,20,10],[Colors.green,Colors.blue,Colors.orange,Colors.purple])))),
      const SizedBox(height:10),
      const Text('5. CALCULATOR - COMPOUND', style: TextStyle(fontWeight: FontWeight.bold)),
      Card(child: Column(children:[ Text('If you save R$calcAmount / month for $calcYears years at 10%:'), Text(calcResult, style: const TextStyle(fontWeight: FontWeight.bold)), Row(children:[ Expanded(child: ElevatedButton(onPressed:(){ setState((){ calcAmount+=100; double total=calcAmount*12*calcYears*1.6; calcResult='You will have ~R${total.toInt()}! You put R${calcAmount*12*calcYears}, compound did rest.'; }); }, child: const Text('+R100'))), Expanded(child: ElevatedButton(onPressed:(){ setState((){ calcYears+=5; double total=calcAmount*12*calcYears*1.6; calcResult='You will have ~R${total.toInt()}!'; }); }, child: const Text('+5 Years'))) ])])),
      const SizedBox(height:10),
      const Text('6. MILLIONAIRE CALCULATOR', style: TextStyle(fontWeight: FontWeight.bold)),
      const Card(child: ListTile(title: Text('Save R500/month from age 15'), subtitle: Text('By age 40, you could have ~R1,000,000+ if 10% growth. Time is superpower.'))),
    ]));
  }
  Widget coachTab(){
    return SingleChildScrollView(padding: const EdgeInsets.all(14), child: Column(children:[
      Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(12)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[ const Text('🧑‍🏫 JARVIS COACH V3', style: TextStyle(color: Colors.white, fontSize:20, fontWeight: FontWeight.bold)), Text('Level: $level | XP: $xp | Coins: $coins | Streak: $streak', style: const TextStyle(color: Colors.white))])),
      const SizedBox(height:12),
      const Text('🏅 YOUR BADGES', style: TextStyle(fontWeight: FontWeight.bold)),
      Text(badges.isEmpty?'No badges yet - Finish lessons to unlock!':badges.joi