import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/user_data.dart';
import '../widgets/clock_widget.dart';
import '../widgets/progress_ring.dart';
import '../widgets/quick_action_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userData = context.watch<UserData>();
    final now = DateTime.now();
    final hour = now.hour;

    String greeting;
    if (hour < 12) {
      greeting = 'صباح الخير';
    } else if (hour < 17) {
      greeting = 'مساء الخير';
    } else {
      greeting = 'مساء الخير';
    }

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$greeting، ${userData.name} 👋',
                      style: const TextStyle(
                        color: Color(0xFFF8FAFC),
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${now.year}/${now.month.toString().padLeft(2, '0')}/${now.day.toString().padLeft(2, '0')}',
                      style: const TextStyle(
                        color: Color(0xFF94A3B8),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6C63FF), Color(0xFF00D9FF)],
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.person, color: Colors.white, size: 24),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const ClockWidget(),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: ProgressRing(
                    title: 'الخطوات',
                    value: 6500 / userData.dailyStepsGoal,
                    icon: Icons.directions_walk_rounded,
                    color: const Color(0xFF00D9FF),
                    subtitle: '${userData.dailyStepsGoal} هدف',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ProgressRing(
                    title: 'الماء',
                    value: 5 / userData.dailyWaterGoal,
                    icon: Icons.water_drop_rounded,
                    color: const Color(0xFF6C63FF),
                    subtitle: '${userData.dailyWaterGoal} أكواب',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ProgressRing(
                    title: 'النوم',
                    value: 7 / userData.sleepHoursGoal,
                    icon: Icons.bedtime_rounded,
                    color: const Color(0xFFA78BFA),
                    subtitle: '${userData.sleepHoursGoal} ساعات',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'إجراءات سريعة',
              style: TextStyle(
                color: Color(0xFFF8FAFC),
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: const [
                Expanded(
                  child: QuickActionCard(
                    icon: Icons.restaurant_rounded,
                    title: 'خطة الوجبات',
                    color: Color(0xFFFF6B6B),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: QuickActionCard(
                    icon: Icons.fitness_center_rounded,
                    title: 'تمارين اليوم',
                    color: Color(0xFF4ADE80),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: QuickActionCard(
                    icon: Icons.self_improvement_rounded,
                    title: 'تأمل',
                    color: Color(0xFFFBBF24),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF151C30),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFF6C63FF).withOpacity(0.1),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'النشاط الأسبوعي',
                    style: TextStyle(
                      color: Color(0xFFF8FAFC),
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 180,
                    child: BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        maxY: 12000,
                        barGroups: [
                          _makeBarData(0, 8500),
                          _makeBarData(1, 7200),
                          _makeBarData(2, 9100),
                          _makeBarData(3, 6500),
                          _makeBarData(4, 7800),
                          _makeBarData(5, 5500),
                          _makeBarData(6, 6200),
                        ],
                        gridData: const FlGridData(show: false),
                        borderData: FlBorderData(show: false),
                        titlesData: const FlTitlesData(
                          leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  BarChartGroupData _makeBarData(int x, double y) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          gradient: const LinearGradient(
            colors: [Color(0xFF6C63FF), Color(0xFF00D9FF)],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
          width: 20,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
        ),
      ],
    );
  }
}
