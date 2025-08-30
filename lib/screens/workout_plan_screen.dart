import 'package:flutter/material.dart';
import '../models/workout.dart';
import '../theme/app_colors.dart';
import '../widgets/workout_timer_widget.dart';

class WorkoutPlanScreen extends StatelessWidget {
  const WorkoutPlanScreen({super.key, required this.workouts});
  final List<Workout> workouts;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.nearBlack,
      appBar: AppBar(
        title: const Text('Upper Body Strength'),
        backgroundColor: AppColors.nearBlack,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            const Center(
              child: Text('45 min • 6 exercises',
                  style: TextStyle(color: AppColors.lightGrey)),
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: const LinearProgressIndicator(
                value: 0.5,
                minHeight: 6,
                backgroundColor: AppColors.surfaceDark,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.lightBlue),
              ),
            ),
            const SizedBox(height: 6),
            const Center(
              child: Text('3/6 exercises completed',
                  style: TextStyle(color: AppColors.lightGrey, fontSize: 12)),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: workouts.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final w = workouts[index];
                  return _ExerciseCard(workout: w);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExerciseCard extends StatelessWidget {
  const _ExerciseCard({required this.workout});
  final Workout workout;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.lightBlue.withOpacity(0.25)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.green),
              const SizedBox(width: 8),
              Expanded(
                child: Text(workout.name,
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w700)),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.green.withOpacity(0.35)),
                ),
                child: const Text('Complete',
                    style: TextStyle(
                        color: Colors.green,
                        fontSize: 12,
                        fontWeight: FontWeight.w600)),
              )
            ],
          ),
          const SizedBox(height: 6),
          Text(
              '${workout.sets} sets • ${workout.reps} reps • ${workout.duration} min',
              style: const TextStyle(color: AppColors.lightGrey, fontSize: 12)),
          const SizedBox(height: 12),
          Text(workout.formInstructions,
              style: const TextStyle(color: AppColors.lightGrey, fontSize: 12)),
          const SizedBox(height: 12),
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => WorkoutTimerWidget(
                        workout: workout,
                        onWorkoutComplete: () {
                          // Handle workout completion
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Workout completed!'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.green,
                  side: BorderSide(color: Colors.green.withOpacity(0.5)),
                  backgroundColor: Colors.green.withOpacity(0.07),
                ),
                icon: const Icon(Icons.play_arrow, size: 16),
                label: const Text('Start'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
