import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';
import 'models.dart';
import 'workouts_tab.dart';
import 'diet_tab.dart';  // ✅ ADD THIS IMPORT

// Colors
const Color bgColor = Color(0xFFFFFBF1);
const Color cardLight = Color(0xFFFFF2D0);
const Color accentPink = Color(0xFFFFB2B2);
const Color accentRed = Color(0xFFE36A6A);
const Color darkBg = Color(0xFF1A1A2E);
 
class AuthService {
  void logout() => print('Logout pressed');
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  late TabController tabController;
  bool isDarkMode = false;

  // User Stats
  double weight = 75.0, height = 175.0, bmi = 0, bmr = 0;
  int age = 28, waterIntake = 0, sleepHours = 0;
  String currentQuote = "💪 The only bad workout is the one that didn't happen.";
  String guideSpeech = "Welcome to your fitness journey! 😊";
  
  // Controllers
  final weightController = TextEditingController(text: "75");
  final heightController = TextEditingController(text: "175");
  final ageController = TextEditingController(text: "28");
  final sleepController = TextEditingController();

  // Quotes
  final List<String> quotes = const [
    "💪 The only bad workout is the one that didn't happen.",
    "🔥 Your body can stand almost anything.",
    "🎯 Don't stop when you're tired. Stop when you're done.",
    "⭐ The hard days are the best.",
  ];

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 4, vsync: this);
    calculateBMI();
    calculateBMR();
    
    Timer.periodic(const Duration(seconds: 30), (timer) {
      if (mounted) setState(() => currentQuote = quotes[Random().nextInt(quotes.length)]);
    });
  }

  void calculateBMI() {
    double w = double.tryParse(weightController.text) ?? weight;
    double h = double.tryParse(heightController.text) ?? height;
    if (w > 0 && h > 0) setState(() => bmi = w / ((h/100) * (h/100)));
  }

  void calculateBMR() {
    double w = double.tryParse(weightController.text) ?? weight;
    double h = double.tryParse(heightController.text) ?? height;
    int a = int.tryParse(ageController.text) ?? age;
    setState(() => bmr = (10 * w) + (6.25 * h) - (5 * a) + 5);
  }

  String getBMICategory() {
    if (bmi < 18.5) return "Underweight";
    if (bmi < 25) return "Normal";
    if (bmi < 30) return "Overweight";
    return "Obese";
  }

  void addWater() => setState(() => waterIntake++);

  void logSleep() {
    int hours = int.tryParse(sleepController.text) ?? 0;
    if (hours > 0) {
      setState(() => sleepHours += hours);
      sleepController.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('😴 Sleep logged: $hours hours'), backgroundColor: accentRed),
      );
    }
  }

  @override
  void dispose() {
    tabController.dispose();
    weightController.dispose();
    heightController.dispose();
    ageController.dispose();
    sleepController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Color bg = isDarkMode ? darkBg : bgColor;
    Color card = isDarkMode ? const Color(0xFF16213E) : cardLight;
    Color text = isDarkMode ? Colors.white : Colors.black;

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        elevation: 0,
        foregroundColor: text,
        title: const Row(
          children: [
            Text("💪", style: TextStyle(fontSize: 24)),
            SizedBox(width: 8),
            Text("FITNESS", style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => setState(() => isDarkMode = !isDarkMode),
          ),
          IconButton(icon: const Icon(Icons.logout), onPressed: () => AuthService().logout()),
        ],
      ),
      body: Column(
        children: [
          // Quote Card
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [accentPink, accentRed]),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Expanded(child: Text(currentQuote, style: const TextStyle(color: Colors.white))),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
                  child: const Icon(Icons.auto_awesome, color: Colors.white, size: 20),
                ),
              ],
            ),
          ),
          
          // Guide Card
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: card, 
              borderRadius: BorderRadius.circular(15), 
              border: Border.all(color: accentPink)
            ),
            child: Row(
              children: [
                CircleAvatar(backgroundColor: accentPink, child: const Text('🤖')),
                const SizedBox(width: 12),
                Expanded(child: Text(guideSpeech, style: TextStyle(color: text))),
              ],
            ),
          ),
          
          const SizedBox(height: 8),
          
          // Tab Bar
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(color: card, borderRadius: BorderRadius.circular(30)),
            child: TabBar(
              controller: tabController,
              indicator: BoxDecoration(borderRadius: BorderRadius.circular(30), color: accentPink),
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey,
              tabs: const [
                Tab(text: 'Home', icon: Icon(Icons.home)),
                Tab(text: 'Workouts', icon: Icon(Icons.fitness_center)),
                Tab(text: 'Diet', icon: Icon(Icons.restaurant)),
                Tab(text: 'Mind', icon: Icon(Icons.self_improvement)),
              ],
            ),
          ),
          
          const SizedBox(height: 8),
          
          // Tab Content - FIXED: Diet tab now shows DietTab widget
          Expanded(
            child: TabBarView(
              controller: tabController,
              children: [
                _buildHomeTab(text, card),
                WorkoutTab(textColor: text, cardColor: card),
                 DietTab(),  // ✅ NOW SHOWS 7-DAY MEAL PLAN
                _buildMindTab(text, card),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeTab(Color text, Color card) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Stats Row
          Row(
            children: [
              _buildStatCard('💧', '$waterIntake/8', Icons.water_drop, accentPink, text),
              const SizedBox(width: 12),
              _buildStatCard('😴', '${sleepHours}h', Icons.bed, accentRed, text),
            ],
          ),
          
          const SizedBox(height: 20),
          
          // BMI Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: card, borderRadius: BorderRadius.circular(20)),
            child: Column(
              children: [
                const Text('BMI Calculator', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: TextField(
                      controller: weightController,
                      decoration: const InputDecoration(labelText: 'Weight (kg)', border: OutlineInputBorder()),
                      keyboardType: TextInputType.number,
                      onChanged: (_) { calculateBMI(); calculateBMR(); },
                    )),
                    const SizedBox(width: 8),
                    Expanded(child: TextField(
                      controller: heightController,
                      decoration: const InputDecoration(labelText: 'Height (cm)', border: OutlineInputBorder()),
                      keyboardType: TextInputType.number,
                      onChanged: (_) { calculateBMI(); calculateBMR(); },
                    )),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(children: [
                      Text('BMI', style: TextStyle(color: Colors.grey[600])),
                      Text(bmi.toStringAsFixed(1), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                      Text(getBMICategory(), style: const TextStyle(fontSize: 12, color: accentRed)),
                    ]),
                    Column(children: [
                      Text('BMR', style: TextStyle(color: Colors.grey[600])),
                      Text('${bmr.toInt()}', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: accentRed)),
                      const Text('kcal/day', style: TextStyle(fontSize: 12)),
                    ]),
                  ],
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 20),
          
          // Water Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: card, borderRadius: BorderRadius.circular(20)),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('💧 Water Intake', style: TextStyle(fontSize: 18)),
                    Text('$waterIntake/8'),
                  ],
                ),
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: waterIntake / 8,
                  backgroundColor: Colors.grey[300],
                  valueColor: const AlwaysStoppedAnimation(accentRed),
                  minHeight: 10,
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: addWater,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accentPink,
                    foregroundColor: Colors.black,
                  ),
                  child: const Text("+1 Glass"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ✅ REMOVED _buildDietTab METHOD - Now using DietTab widget directly

  Widget _buildMindTab(Color text, Color card) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: card, borderRadius: BorderRadius.circular(15)),
            child: Column(
              children: [
                const Text('😴 Sleep Tracking', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Text('Total: $sleepHours hours', style: const TextStyle(fontSize: 16)),
                TextField(
                  controller: sleepController,
                  decoration: const InputDecoration(labelText: 'Hours slept', border: OutlineInputBorder()),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: logSleep,
                  style: ElevatedButton.styleFrom(backgroundColor: accentRed),
                  child: const Text('Log Sleep'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String emoji, String value, IconData icon, Color color, Color text) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.2), 
          borderRadius: BorderRadius.circular(15), 
          border: Border.all(color: color)
        ),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 8),
            Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: text)),
          ],
        ),
      ),
    );
  }
}