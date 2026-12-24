import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/user_data.dart';

class HealthScreen extends StatefulWidget {
  const HealthScreen({super.key});

  @override
  State<HealthScreen> createState() => _HealthScreenState();
}

class _HealthScreenState extends State<HealthScreen> {
  final _stepsController = TextEditingController();
  final _waterController = TextEditingController();
  final _sleepController = TextEditingController();
  final _weightController = TextEditingController();

  @override
  void dispose() {
    _stepsController.dispose();
    _waterController.dispose();
    _sleepController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userData = context.watch<UserData>();
    final bmi = userData.bmi;
    String bmiCategory;
    Color bmiColor;
    if (bmi < 18.5) {
      bmiCategory = 'نقص في الوزن';
      bmiColor = const Color(0xFFFBBF24);
    } else if (bmi < 25) {
      bmiCategory = 'وزن مثالي';
      bmiColor = const Color(0xFF4ADE80);
    } else if (bmi < 30) {
      bmiCategory = 'زيادة في الوزن';
      bmiColor = const Color(0xFFFBBF24);
    } else {
      bmiCategory = 'سمنة';
      bmiColor = const Color(0xFFFF6B6B);
    }

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'الصحة والعافية ❤️',
              style: TextStyle(
                color: Color(0xFFF8FAFC),
                fontSize: 24,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF6C63FF), Color(0xFFA78BFA)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  const Text(
                    'مؤشر كتلة الجسم',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    bmi.toStringAsFixed(1),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 48,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: bmiColor.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      bmiCategory,
                      style: TextStyle(color: bmiColor, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'الأهداف اليومية',
              style: TextStyle(
                color: Color(0xFFF8FAFC),
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            _buildGoalCard(
              icon: Icons.directions_walk_rounded,
              title: 'الخطوات',
              value: '${userData.dailyStepsGoal}',
              unit: 'خطوة',
              color: const Color(0xFF00D9FF),
              controller: _stepsController,
              onSave: (v) => userData.updateGoals(steps: int.tryParse(v)),
            ),
            const SizedBox(height: 12),
            _buildGoalCard(
              icon: Icons.water_drop_rounded,
              title: 'الماء',
              value: '${userData.dailyWaterGoal}',
              unit: 'كوب',
              color: const Color(0xFF6C63FF),
              controller: _waterController,
              onSave: (v) => userData.updateGoals(water: int.tryParse(v)),
            ),
            const SizedBox(height: 12),
            _buildGoalCard(
              icon: Icons.bedtime_rounded,
              title: 'النوم',
              value: '${userData.sleepHoursGoal}',
              unit: 'ساعة',
              color: const Color(0xFFA78BFA),
              controller: _sleepController,
              onSave: (v) => userData.updateGoals(sleep: int.tryParse(v)),
            ),
            const SizedBox(height: 24),
            const Text(
              'المعلومات الشخصية',
              style: TextStyle(
                color: Color(0xFFF8FAFC),
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            _buildProfileCard(userData),
          ],
        ),
      ),
    );
  }

  Widget _buildGoalCard({
    required IconData icon,
    required String title,
    required String value,
    required String unit,
    required Color color,
    required TextEditingController controller,
    required Function(String) onSave,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF151C30),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Color(0xFFF8FAFC), fontWeight: FontWeight.w600)),
                Text('$value $unit', style: TextStyle(color: color, fontSize: 13)),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.edit_rounded, color: color.withOpacity(0.7), size: 20),
            onPressed: () => _showEditDialog(title, value, unit, controller, onSave),
          ),
        ],
      ),
    );
  }

  void _showEditDialog(String title, String current, String unit,
      TextEditingController controller, Function(String) onSave) {
    controller.text = current;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF151C30),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('تعديل $title', style: const TextStyle(color: Color(0xFFF8FAFC))),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Color(0xFFF8FAFC)),
          decoration: InputDecoration(
            suffixText: unit,
            filled: true,
            fillColor: const Color(0xFF0A0E21),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              onSave(controller.text);
              Navigator.pop(ctx);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6C63FF),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileCard(UserData userData) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF151C30),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          _buildProfileRow('الاسم', userData.name),
          const Divider(color: Color(0xFF1E293B)),
          _buildProfileRow('العمر', '${userData.age} سنة'),
          const Divider(color: Color(0xFF1E293B)),
          _buildProfileRow('الوزن', '${userData.weight} كغم'),
          const Divider(color: Color(0xFF1E293B)),
          _buildProfileRow('الطول', '${userData.height} سم'),
          const Divider(color: Color(0xFF1E293B)),
          _buildProfileRow('الجنس', userData.gender),
        ],
      ),
    );
  }

  Widget _buildProfileRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Color(0xFF94A3B8))),
          Text(value, style: const TextStyle(color: Color(0xFFF8FAFC), fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
