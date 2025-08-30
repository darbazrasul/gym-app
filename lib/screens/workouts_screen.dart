import 'package:flutter/material.dart';
import '../models/workout.dart';
import '../theme/app_colors.dart';
import '../widgets/workout_card.dart';

class WorkoutsScreen extends StatefulWidget {
  const WorkoutsScreen({super.key});

  @override
  State<WorkoutsScreen> createState() => _WorkoutsScreenState();
}

class _WorkoutsScreenState extends State<WorkoutsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';
  List<Workout> _filteredWorkouts = [];
  bool _isSearching = false;

  // Sample workout data
  final List<Workout> _allWorkouts = [
    Workout(
      id: '1',
      name: 'Push-ups',
      description:
          'A classic bodyweight exercise that targets chest, shoulders, and triceps.',
      videoUrl:
          'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
      youtubeUrl: 'https://www.youtube.com/embed/IODxDxX7oi4',
      formInstructions:
          'Start in a plank position with hands slightly wider than shoulders. Lower your body until your chest nearly touches the floor, then push back up.',
      sets: 3,
      reps: 15,
      muscleGroup: 'Chest',
      difficulty: 'Beginner',
      duration: 5,
      restTime: 60,
      equipment: 'None',
      tips: [
        'Keep your body in a straight line',
        'Breathe steadily throughout the movement',
        'Engage your core muscles'
      ],
    ),
    Workout(
      id: '2',
      name: 'Squats',
      description:
          'A fundamental lower body exercise that builds strength in legs and glutes.',
      videoUrl:
          'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
      youtubeUrl: 'https://www.youtube.com/embed/aclHkVaku9U',
      formInstructions:
          'Stand with feet shoulder-width apart. Lower your body as if sitting back into a chair, keeping your knees behind your toes.',
      sets: 4,
      reps: 12,
      muscleGroup: 'Legs',
      difficulty: 'Beginner',
      duration: 8,
      restTime: 90,
      equipment: 'None',
      tips: [
        'Keep your chest up',
        'Push through your heels',
        'Go as low as your flexibility allows'
      ],
    ),
    Workout(
      id: '3',
      name: 'Pull-ups',
      description:
          'An advanced upper body exercise that targets back and biceps.',
      videoUrl:
          'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
      youtubeUrl: 'https://www.youtube.com/embed/eGo4IYlbE5g',
      formInstructions:
          'Hang from a pull-up bar with hands slightly wider than shoulders. Pull your body up until your chin is above the bar.',
      sets: 3,
      reps: 8,
      muscleGroup: 'Back',
      difficulty: 'Advanced',
      duration: 10,
      restTime: 120,
      equipment: 'Pull-up bar',
      tips: [
        'Engage your back muscles',
        'Avoid swinging your body',
        'Lower yourself with control'
      ],
    ),
    Workout(
      id: '4',
      name: 'Plank',
      description:
          'A core stability exercise that strengthens your entire midsection.',
      videoUrl:
          'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4',
      youtubeUrl: 'https://www.youtube.com/embed/ASdvN_XEl_c',
      formInstructions:
          'Hold a plank position with your body in a straight line from head to heels, engaging your core muscles.',
      sets: 3,
      reps: 1,
      muscleGroup: 'Core',
      difficulty: 'Beginner',
      duration: 3,
      restTime: 60,
      equipment: 'None',
      tips: [
        'Keep your body straight',
        'Don\'t let your hips sag',
        'Breathe steadily'
      ],
    ),
  ];

  final List<String> _categories = [
    'All',
    'Chest',
    'Back',
    'Legs',
    'Shoulders',
    'Arms',
    'Core',
    'Cardio'
  ];

  @override
  void initState() {
    super.initState();
    _filteredWorkouts = _allWorkouts;
  }

  void _filterWorkouts() {
    setState(() {
      _filteredWorkouts = _allWorkouts.where((workout) {
        final matchesSearch = workout.name
                .toLowerCase()
                .contains(_searchController.text.toLowerCase()) ||
            workout.description
                .toLowerCase()
                .contains(_searchController.text.toLowerCase());
        final matchesCategory = _selectedCategory == 'All' ||
            workout.muscleGroup == _selectedCategory;
        return matchesSearch && matchesCategory;
      }).toList();
    });
  }

  List<Workout> get _featuredWorkouts => _allWorkouts.take(3).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.nearBlack,
      appBar: AppBar(
        title: const Text('Workouts',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.surfaceDark,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildCategories(),
          Expanded(
              child: _isSearching || _selectedCategory != 'All'
                  ? _buildWorkoutList()
                  : _buildHomeContent()),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          setState(() => _isSearching = value.isNotEmpty);
          _filterWorkouts();
        },
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: 'Search workouts...',
          hintStyle: const TextStyle(color: AppColors.darkGrey),
          prefixIcon: const Icon(Icons.search, color: AppColors.darkGrey),
          suffixIcon: _isSearching
              ? IconButton(
                  icon: const Icon(Icons.clear, color: AppColors.darkGrey),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _isSearching = false);
                    _filterWorkouts();
                  },
                )
              : null,
          filled: true,
          fillColor: AppColors.surfaceDark,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }

  Widget _buildCategories() {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = _selectedCategory == category;
          return Container(
            margin: const EdgeInsets.only(right: 12),
            child: FilterChip(
              label: Text(category,
                  style: TextStyle(
                      color: isSelected ? Colors.white : AppColors.darkGrey,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal)),
              selected: isSelected,
              onSelected: (selected) {
                setState(() => _selectedCategory = category);
                _filterWorkouts();
              },
              backgroundColor: AppColors.surfaceDark,
              selectedColor: AppColors.pink,
              checkmarkColor: Colors.white,
              side: BorderSide(
                  color: isSelected ? AppColors.pink : AppColors.darkGrey),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHomeContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Featured Workouts
          const Text('Featured Workouts',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          SizedBox(
            height: 140, // Height to match featured cards
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _featuredWorkouts.length,
              itemBuilder: (context, index) => Container(
                width: 200, // Width for featured cards
                margin: const EdgeInsets.only(right: 16),
                child: WorkoutCard(
                    workout: _featuredWorkouts[index], isFeatured: true),
              ),
            ),
          ),
          const SizedBox(height: 32),

          // All Workouts
          const Text('All Workouts',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _buildWorkoutGrid(),
        ],
      ),
    );
  }

  Widget _buildWorkoutList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _filteredWorkouts.length,
      itemBuilder: (context, index) => Container(
        margin: const EdgeInsets.only(bottom: 16),
        child:
            WorkoutCard(workout: _filteredWorkouts[index], isFeatured: false),
      ),
    );
  }

  Widget _buildWorkoutGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.8),
      itemCount: _allWorkouts.length,
      itemBuilder: (context, index) =>
          WorkoutCard(workout: _allWorkouts[index], isFeatured: false),
    );
  }
}
