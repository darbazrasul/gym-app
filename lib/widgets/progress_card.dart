import 'package:flutter/material.dart';
import '../models/user.dart';

class ProgressCard extends StatelessWidget {
  final User user;

  const ProgressCard({
    super.key,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.trending_up, color: Colors.green),
                const SizedBox(width: 8),
                const Text(
                  'Progress Overview',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
              ],
            ),
            const SizedBox(height: 16),

            // Progress metrics
            Row(
              children: [
                Expanded(
                  child: _buildProgressMetric(
                    label: 'Weight',
                    value:
                        '${user.progress['weight']?.toStringAsFixed(1) ?? 'N/A'} kg',
                    icon: Icons.monitor_weight,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildProgressMetric(
                    label: 'Height',
                    value:
                        '${user.progress['height']?.toStringAsFixed(0) ?? 'N/A'} cm',
                    icon: Icons.height,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Attendance tracking
            _buildAttendanceSection(),
            const SizedBox(height: 16),

            // Workout completion
            _buildWorkoutCompletionSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressMetric({
    required String label,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAttendanceSection() {
    final totalDays = DateTime.now().difference(user.joinDate).inDays;
    final attendanceDays = user.attendanceDates.length;
    final attendanceRate =
        totalDays > 0 ? (attendanceDays / totalDays * 100) : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.calendar_today, color: Colors.orange, size: 20),
            const SizedBox(width: 8),
            const Text(
              'Attendance',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            Text(
              '${attendanceRate.toStringAsFixed(1)}%',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: attendanceRate / 100,
          backgroundColor: Colors.grey[300],
          valueColor: const AlwaysStoppedAnimation<Color>(Colors.orange),
        ),
        const SizedBox(height: 8),
        Text(
          '$attendanceDays days attended out of $totalDays total days',
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildWorkoutCompletionSection() {
    final completedWorkouts = user.completedWorkouts.length;
    const totalWorkoutsThisWeek =
        5; // Mock data - in real app this would be calculated
    final completionRate = totalWorkoutsThisWeek > 0
        ? (completedWorkouts / totalWorkoutsThisWeek * 100)
        : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.fitness_center, color: Colors.purple, size: 20),
            const SizedBox(width: 8),
            const Text(
              'This Week\'s Workouts',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            Text(
              '${completionRate.toStringAsFixed(0)}%',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.purple,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: completionRate / 100,
          backgroundColor: Colors.grey[300],
          valueColor: const AlwaysStoppedAnimation<Color>(Colors.purple),
        ),
        const SizedBox(height: 8),
        Text(
          '$completedWorkouts completed out of $totalWorkoutsThisWeek planned',
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }
}
