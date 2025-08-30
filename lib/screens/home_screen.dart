import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../theme/app_colors.dart';
import '../models/workout.dart';
import '../models/meal.dart';
import '../models/user.dart';
import '../widgets/workout_summary_card.dart';
import '../widgets/meal_summary_card.dart';
import '../widgets/supplement_summary_card.dart';
import '../widgets/progress_card.dart';
import 'workout_plan_screen.dart';
import 'meal_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Mock data - in real app this would come from API/database
  late User currentUser;
  List<Workout> todayWorkouts = [];
  List<Meal> todayMeals = [];
  List<Meal> todaySupplements = [];

  @override
  void initState() {
    super.initState();
    _loadMockData();
  }

  void _loadMockData() {
    // Mock user data
    currentUser = User(
      id: '1',
      name: 'John Doe',
      email: 'john@example.com',
      membershipType: 'beginner',
      trainerId: 'trainer1',
      hasActiveCourse: false,
      currentCourse: '',
      completedWorkouts: [],
      attendanceDates: [],
      progress: {'weight': 70.0, 'height': 175.0},
      joinDate: DateTime.now().subtract(const Duration(days: 30)),
      profileImage: 'https://via.placeholder.com/150',
    );

    // Mock today's workouts
    todayWorkouts = [
      Workout(
        id: '1',
        name: 'Push-ups',
        description: 'Classic bodyweight exercise for chest and triceps',
        videoUrl: 'https://example.com/pushups.mp4',
        youtubeUrl:
            'https://www.youtube.com/embed/uJmYpr_CPBo?si=wGaIKona_kCS-jLe',
        formInstructions:
            'Keep your body straight, lower chest to ground, push back up',
        sets: 3,
        reps: 10,
        muscleGroup: 'Chest',
        difficulty: 'Beginner',
        duration: 5,
        restTime: 60,
        equipment: 'None',
        tips: ['Keep core tight', 'Breathe steadily', 'Full range of motion'],
      ),
      Workout(
        id: '2',
        name: 'Squats',
        description: 'Fundamental lower body exercise',
        videoUrl: 'https://example.com/squats.mp4',
        youtubeUrl:
            'https://www.youtube.com/embed/uJmYpr_CPBo?si=wGaIKona_kCS-jLe',
        formInstructions: 'Feet shoulder-width apart, lower hips back and down',
        sets: 3,
        reps: 15,
        muscleGroup: 'Legs',
        difficulty: 'Beginner',
        duration: 8,
        restTime: 90,
        equipment: 'None',
        tips: ['Knees over toes', 'Keep chest up', 'Go parallel to ground'],
      ),
      Workout(
        id: '3',
        name: 'Plank',
        description: 'Core strengthening exercise',
        videoUrl: 'https://example.com/plank.mp4',
        youtubeUrl:
            'https://www.youtube.com/embed/uJmYpr_CPBo?si=wGaIKona_kCS-jLe',
        formInstructions: 'Hold body in straight line from head to heels',
        sets: 3,
        reps: 1,
        muscleGroup: 'Core',
        difficulty: 'Beginner',
        duration: 30,
        restTime: 45,
        equipment: 'None',
        tips: ['Engage core', 'Don\'t let hips sag', 'Breathe normally'],
      ),
    ];

    // Mock today's meals
    todayMeals = [
      Meal(
        id: '1',
        name: 'Protein Oatmeal Bowl',
        description: 'High-protein breakfast to fuel your workout',
        type: 'breakfast',
        timing: '7:00 AM',
        ingredients: ['Oats', 'Protein powder', 'Banana', 'Almonds'],
        calories: 350,
        protein: 25.0,
        carbs: 45.0,
        fats: 12.0,
        imageUrl: 'https://via.placeholder.com/150',
        instructions: [
          'Mix oats with water',
          'Add protein powder',
          'Top with fruits'
        ],
        isSupplement: false,
      ),
      Meal(
        id: '2',
        name: 'Grilled Chicken Salad',
        description: 'Lean protein with fresh vegetables',
        type: 'lunch',
        timing: '12:30 PM',
        ingredients: [
          'Chicken breast',
          'Mixed greens',
          'Tomatoes',
          'Olive oil'
        ],
        calories: 280,
        protein: 35.0,
        carbs: 8.0,
        fats: 15.0,
        imageUrl: 'https://via.placeholder.com/150',
        instructions: ['Grill chicken', 'Mix salad', 'Add dressing'],
        isSupplement: false,
      ),
    ];

    // Mock today's supplements
    todaySupplements = [
      Meal(
        id: '3',
        name: 'Whey Protein',
        description: 'Post-workout protein shake',
        type: 'supplement',
        timing: 'Immediately after workout',
        ingredients: ['Whey protein powder', 'Water', 'Banana'],
        calories: 120,
        protein: 24.0,
        carbs: 8.0,
        fats: 1.0,
        imageUrl: 'https://via.placeholder.com/150',
        instructions: ['Mix with water', 'Add banana if desired'],
        isSupplement: true,
      ),
      Meal(
        id: '4',
        name: 'Multivitamin',
        description: 'Daily essential vitamins and minerals',
        type: 'supplement',
        timing: 'With breakfast',
        ingredients: ['Multivitamin tablet'],
        calories: 0,
        protein: 0.0,
        carbs: 0.0,
        fats: 0.0,
        imageUrl: 'https://via.placeholder.com/150',
        instructions: ['Take with food'],
        isSupplement: true,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.nearBlack,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with greeting
              _buildHeader(),
              const SizedBox(height: 24),

              // Today's Plan summary
              const SizedBox(height: 24),

              // Summary Cards Section
              _buildSummaryCardsSection(),
              const SizedBox(height: 24),

              // Progress Section
              _buildProgressSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        CircleAvatar(
          radius: 25,
          backgroundImage: NetworkImage(currentUser.profileImage),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome back,',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.lightGrey,
                ),
              ),
              Text(
                currentUser.name,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () {
            // Notification bell action
          },
          icon: const Icon(Icons.notifications_outlined),
        ),
      ],
    );
  }

  Widget _buildSummaryCardsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Today's Plan",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              DateFormat('EEEE, MMM d').format(DateTime.now()),
              style: TextStyle(
                fontSize: 14,
                color: AppColors.lightGrey,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Beginner course activation notice
        if (currentUser.membershipType == 'beginner' &&
            !currentUser.hasActiveCourse)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.darkBlue.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.darkBlue.withOpacity(0.4)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.info_outline, color: AppColors.lightBlue),
                    const SizedBox(width: 8),
                    Text(
                      'Beginner Course Activated',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.lightBlue,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Your beginner course is now active! Contact your trainer to get your personalized workout plan.',
                  style: TextStyle(
                    color: AppColors.lightGrey,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

        const SizedBox(height: 16),

        // Summary Cards
        WorkoutSummaryCard(
          workouts: todayWorkouts,
          onStartPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => WorkoutPlanScreen(workouts: todayWorkouts),
              ),
            );
          },
        ),
        const SizedBox(height: 16),

        MealSummaryCard(
          meals: todayMeals,
          onStartPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => MealDetailScreen(meals: todayMeals),
              ),
            );
          },
        ),
        const SizedBox(height: 16),

        SupplementSummaryCard(
          supplements: todaySupplements,
          onStartPressed: () {
            // Navigate to supplements detail screen
            _showSupplementsDetailScreen();
          },
        ),
      ],
    );
  }

  void _showSupplementsDetailScreen() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.8,
        minChildSize: 0.5,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) => Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    'Today\'s Supplements',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: todaySupplements.length,
                  itemBuilder: (context, index) {
                    final supplement = todaySupplements[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundImage: NetworkImage(supplement.imageUrl),
                        ),
                        title: Text(supplement.name),
                        subtitle: Text(supplement.description),
                        trailing: Text('${supplement.protein}g protein'),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Your Progress',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        ProgressCard(user: currentUser),
      ],
    );
  }
}
