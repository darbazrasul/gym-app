import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../theme/app_colors.dart';

class MealDetailScreen extends StatelessWidget {
  final List<Meal> meals;

  const MealDetailScreen({
    super.key,
    required this.meals,
  });

  @override
  Widget build(BuildContext context) {
    // Group meals by type
    final mealsByType = <String, List<Meal>>{};
    for (final meal in meals) {
      mealsByType.putIfAbsent(meal.type, () => []).add(meal);
    }

    return Scaffold(
      backgroundColor: AppColors.nearBlack,
      appBar: AppBar(
        title: const Text(
          'Today\'s Meals',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.surfaceDark,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary card
            _buildSummaryCard(),
            const SizedBox(height: 24),

            // Meals by type
            ...mealsByType.entries.map((entry) {
              return _buildMealTypeSection(entry.key, entry.value);
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard() {
    final totalCalories = meals.fold(0, (total, meal) => total + meal.calories);
    final totalProtein = meals.fold(0.0, (total, meal) => total + meal.protein);
    final totalCarbs = meals.fold(0.0, (total, meal) => total + meal.carbs);
    final totalFats = meals.fold(0.0, (total, meal) => total + meal.fats);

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
            const Text(
              'Daily Nutrition Summary',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildNutritionSummaryItem(
                    icon: Icons.local_fire_department,
                    label: 'Calories',
                    value: '$totalCalories',
                    unit: 'cal',
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildNutritionSummaryItem(
                    icon: Icons.fitness_center,
                    label: 'Protein',
                    value: '${totalProtein.toInt()}',
                    unit: 'g',
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildNutritionSummaryItem(
                    icon: Icons.grain,
                    label: 'Carbs',
                    value: '${totalCarbs.toInt()}',
                    unit: 'g',
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildNutritionSummaryItem(
                    icon: Icons.water_drop,
                    label: 'Fats',
                    value: '${totalFats.toInt()}',
                    unit: 'g',
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNutritionSummaryItem({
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
            '$value $unit',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.lightGrey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMealTypeSection(String mealType, List<Meal> typeMeals) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _getMealTypeColor(mealType).withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                _getMealTypeIcon(mealType),
                color: _getMealTypeColor(mealType),
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              mealType.toUpperCase(),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: _getMealTypeColor(mealType),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...typeMeals.map((meal) => _buildMealDetailCard(meal)).toList(),
      ],
    );
  }

  Widget _buildMealDetailCard(Meal meal) {
    return Card(
      color: AppColors.surfaceDark,
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Meal header
            Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      image: NetworkImage(meal.imageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        meal.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        meal.description,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.lightGrey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Timing
            _buildDetailRow(
              icon: Icons.access_time,
              label: 'When to ${meal.isSupplement ? 'take' : 'eat'}',
              value: meal.timing,
              color: Colors.blue,
            ),
            const SizedBox(height: 12),

            // Ingredients
            _buildDetailRow(
              icon: Icons.list,
              label: 'Ingredients',
              value: meal.ingredients.join(', '),
              color: Colors.green,
            ),
            const SizedBox(height: 12),

            // Instructions
            if (meal.instructions.isNotEmpty) ...[
              _buildDetailRow(
                icon: Icons.format_list_numbered,
                label: 'Instructions',
                value: meal.instructions.join('\n'),
                color: Colors.orange,
              ),
              const SizedBox(height: 12),
            ],

            // Nutritional breakdown
            const Text(
              'Nutritional Information',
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
                  child: _buildNutritionCard(
                    label: 'Calories',
                    value: '${meal.calories}',
                    unit: 'cal',
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildNutritionCard(
                    label: 'Protein',
                    value: '${meal.protein}',
                    unit: 'g',
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildNutritionCard(
                    label: 'Carbs',
                    value: '${meal.carbs}',
                    unit: 'g',
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildNutritionCard(
                    label: 'Fats',
                    value: '${meal.fats}',
                    unit: 'g',
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(
            icon,
            size: 16,
            color: color,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.lightGrey,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNutritionCard({
    required String label,
    required String value,
    required String unit,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '$value $unit',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Color _getMealTypeColor(String type) {
    switch (type.toLowerCase()) {
      case 'breakfast':
        return Colors.orange;
      case 'lunch':
        return Colors.green;
      case 'dinner':
        return Colors.purple;
      case 'snack':
        return AppColors.lightBlue;
      case 'supplement':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  IconData _getMealTypeIcon(String type) {
    switch (type.toLowerCase()) {
      case 'breakfast':
        return Icons.wb_sunny;
      case 'lunch':
        return Icons.restaurant;
      case 'dinner':
        return Icons.nights_stay;
      case 'snack':
        return Icons.cake;
      case 'supplement':
        return Icons.medication;
      default:
        return Icons.fastfood;
    }
  }
}
