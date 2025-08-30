import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../theme/app_colors.dart';

class SupplementSummaryCard extends StatelessWidget {
  final List<Meal> supplements;
  final VoidCallback onStartPressed;

  const SupplementSummaryCard({
    super.key,
    required this.supplements,
    required this.onStartPressed,
  });

  @override
  Widget build(BuildContext context) {
    // Calculate summary data
    final supplementTypes = supplements.map((s) => s.name).toList();
    final totalSupplements = supplements.length;
    final completedSupplements =
        0; // Mock data - in real app this would come from user data
    final completionRate = totalSupplements > 0
        ? (completedSupplements / totalSupplements * 100)
        : 0.0;

    // Calculate total nutritional values
    final totalCalories =
        supplements.fold(0, (total, supplement) => total + supplement.calories);
    final totalProtein = supplements.fold(
        0.0, (total, supplement) => total + supplement.protein);

    return Card(
      color: AppColors.surfaceDark,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.medication,
                    color: Colors.orange,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Today\'s Supplements',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        '$totalSupplements supplements',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.lightGrey,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.orange.withOpacity(0.4)),
                  ),
                  child: Text(
                    '${completionRate.toInt()}%',
                    style: const TextStyle(
                      color: Colors.orange,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Supplement types
            if (supplementTypes.isNotEmpty) ...[
              const Text(
                'Supplements',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: supplementTypes
                    .map((supplementName) => Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.orange.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.orange.withOpacity(0.4),
                            ),
                          ),
                          child: Text(
                            supplementName,
                            style: const TextStyle(
                              color: Colors.orange,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ))
                    .toList(),
              ),
              const SizedBox(height: 20),
            ],

            // Nutritional summary
            const Text(
              'Supplement Summary',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildNutritionItem(
                    icon: Icons.local_fire_department,
                    label: 'Calories',
                    value: '$totalCalories',
                    unit: 'cal',
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildNutritionItem(
                    icon: Icons.fitness_center,
                    label: 'Protein',
                    value: '${totalProtein.toInt()}',
                    unit: 'g',
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildNutritionItem(
                    icon: Icons.schedule,
                    label: 'Next Dose',
                    value: _getNextSupplementTime(),
                    unit: '',
                    color: Colors.purple,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Supplement stats
            Row(
              children: [
                Expanded(
                  child: _buildStatItem(
                    icon: Icons.list_alt,
                    label: 'Total',
                    value: '$totalSupplements',
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatItem(
                    icon: Icons.check_circle,
                    label: 'Taken',
                    value: '$completedSupplements',
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatItem(
                    icon: Icons.medication_outlined,
                    label: 'Remaining',
                    value: '${totalSupplements - completedSupplements}',
                    color: Colors.red,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Start button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onStartPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.medication),
                    SizedBox(width: 8),
                    Text(
                      'View Supplements',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNutritionItem({
    required IconData icon,
    required String label,
    required String value,
    required String unit,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 8),
          Text(
            unit.isNotEmpty ? '$value $unit' : value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: AppColors.lightGrey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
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
              color: AppColors.lightGrey,
            ),
          ),
        ],
      ),
    );
  }

  String _getNextSupplementTime() {
    if (supplements.isEmpty) return 'N/A';

    // Find the next supplement based on timing
    final upcomingSupplements = supplements.where((supplement) {
      // Simple logic - in real app you'd parse the timing properly
      return supplement.timing.contains('after') ||
          supplement.timing.contains('PM') ||
          supplement.timing.contains('evening');
    }).toList();

    if (upcomingSupplements.isNotEmpty) {
      return upcomingSupplements.first.timing;
    }
    return 'N/A';
  }
}
