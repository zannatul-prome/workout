import 'package:flutter/material.dart';
import 'models.dart';

class MindTab extends StatelessWidget {
  final List<StretchingExercise> stretches;
  final int sleepHours;
  final int sleepMinutes;
  final double sleepQuality;
  final Color textColor;
  final Color cardColor;
  final Function(StretchingExercise) onStartStretch;
  final Function(int, int, double) onLogSleep;
  final TextEditingController sleepController;
  final Function(double) onSleepQualityChanged;

  const MindTab({
    super.key,
    required this.stretches,
    required this.sleepHours,
    required this.sleepMinutes,
    required this.sleepQuality,
    required this.textColor,
    required this.cardColor,
    required this.onStartStretch,
    required this.onLogSleep,
    required this.sleepController,
    required this.onSleepQualityChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('🧘‍♂️ Stretching Exercises', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.2,
            children: stretches.map((stretch) {
              return GestureDetector(
                onTap: () => onStartStretch(stretch),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: stretch.color, borderRadius: BorderRadius.circular(15)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(stretch.icon, style: const TextStyle(fontSize: 30)),
                      const SizedBox(height: 8),
                      Text(stretch.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text(stretch.description, style: const TextStyle(fontSize: 10)),
                      Text('${stretch.duration}s', style: const TextStyle(fontSize: 12)),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          
          const SizedBox(height: 20),
          
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: cardColor, borderRadius: BorderRadius.circular(15)),
            child: Column(
              children: [
                const Text('😴 Sleep Tracking', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Text('Total: $sleepHours h $sleepMinutes m', style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: sleepController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Hours',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                          filled: true,
                          fillColor: const Color(0xFFFFFBF1),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: DropdownButtonFormField<double>(
                        value: sleepQuality > 0 ? sleepQuality : null,
                        hint: const Text('Quality'),
                        decoration: InputDecoration(
                          labelText: 'Quality',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                          filled: true,
                          fillColor: const Color(0xFFFFFBF1),
                        ),
                        items: const [
                          DropdownMenuItem(value: 0.2, child: Text('Poor 😔')),
                          DropdownMenuItem(value: 0.4, child: Text('Fair 😐')),
                          DropdownMenuItem(value: 0.6, child: Text('Good 🙂')),
                          DropdownMenuItem(value: 0.8, child: Text('Very Good 😊')),
                          DropdownMenuItem(value: 1.0, child: Text('Excellent 😴')),
                        ],
                        onChanged: (value) => onSleepQualityChanged(value!),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {
                    int hours = int.tryParse(sleepController.text) ?? 0;
                    if (hours > 0 && sleepQuality > 0) {
                      onLogSleep(hours, 0, sleepQuality);
                      sleepController.clear();
                      onSleepQualityChanged(0.0);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Please enter hours and select quality')),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE36A6A),
                    minimumSize: const Size(double.infinity, 45),
                  ),
                  child: const Text('Log Sleep'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}