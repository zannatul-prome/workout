import 'package:flutter/material.dart';

class DietTab extends StatelessWidget {
  // 7-day meal plan
  final List<Map<String, String>> weeklyPlan = const [
    {
      'day': 'Day 1',
      'breakfast': 'Luchi & Alur Dom',
      'lunch': 'Rice + Macher Jhol',
      'dinner': 'Rice + Dal + Aloo Bhaja',
    },
    {
      'day': 'Day 2',
      'breakfast': 'Mughlai Paratha',
      'lunch': 'Rice + Mangsho Jhol',
      'dinner': 'Rice + Dal + Begun Bhaja',
    },
    {
      'day': 'Day 3',
      'breakfast': 'Radhaballavi',
      'lunch': 'Rice + Chingri Curry',
      'dinner': 'Rice + Cholar Dal + Aloo',
    },
    {
      'day': 'Day 4',
      'breakfast': 'Kochuri & Cholar Dal',
      'lunch': 'Rice + Ilish Bhapa',
      'dinner': 'Rice + Dal + Potol Bhaja',
    },
    {
      'day': 'Day 5',
      'breakfast': 'Puri & Sabji',
      'lunch': 'Rice + Kosha Mangsho',
      'dinner': 'Rice + Dal + Kumro Bhaja',
    },
    {
      'day': 'Day 6',
      'breakfast': 'Paratha & Dal',
      'lunch': 'Rice + Pabda Jhal',
      'dinner': 'Rice + Musur Dal + Aloo',
    },
    {
      'day': 'Day 7',
      'breakfast': 'Luchi & Cholar Dal',
      'lunch': 'Rice + Chitol Muitha',
      'dinner': 'Rice + Cholar Dal + Begun',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 7,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white,
                  const Color(0xFFFFB2B2).withOpacity(0.1),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Day
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE36A6A),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      weeklyPlan[index]['day']!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Breakfast
                  Row(
                    children: [
                      const Text('🍚', style: TextStyle(fontSize: 24)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Breakfast',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                            Text(
                              weeklyPlan[index]['breakfast']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  
                  // Lunch
                  Row(
                    children: [
                      const Text('🍛', style: TextStyle(fontSize: 24)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Lunch',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                            Text(
                              weeklyPlan[index]['lunch']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  
                  // Dinner
                  Row(
                    children: [
                      const Text('🍲', style: TextStyle(fontSize: 24)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Dinner',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                            Text(
                              weeklyPlan[index]['dinner']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}