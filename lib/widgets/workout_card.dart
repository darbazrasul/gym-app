import 'package:flutter/material.dart';
import 'package:chewie/chewie.dart';
import 'package:video_player/video_player.dart';
import '../models/workout.dart';
import '../theme/app_colors.dart';
import '../screens/workout_detail_screen.dart';

class WorkoutCard extends StatefulWidget {
  final Workout workout;
  final bool isFeatured;

  const WorkoutCard({
    super.key,
    required this.workout,
    this.isFeatured = false,
  });

  @override
  State<WorkoutCard> createState() => _WorkoutCardState();
}

class _WorkoutCardState extends State<WorkoutCard> {
  bool _isExpanded = false;
  ChewieController? _chewieController;
  VideoPlayerController? _videoPlayerController;

  @override
  void initState() {
    super.initState();
    // No longer initializing video for featured cards since we removed video display
  }

  void _initializeVideo() async {
    try {
      _videoPlayerController = VideoPlayerController.networkUrl(
        Uri.parse(widget.workout.videoUrl),
      );
      await _videoPlayerController!.initialize();
      if (mounted) {
        _chewieController = ChewieController(
          videoPlayerController: _videoPlayerController!,
          autoPlay: false,
          looping: true,
          aspectRatio: 16 / 9,
          placeholder: Container(
            color: AppColors.surfaceDark,
            child: const Center(
              child: Icon(Icons.play_circle_outline,
                  size: 50, color: AppColors.darkGrey),
            ),
          ),
          errorBuilder: (context, errorMessage) {
            return Container(
              color: AppColors.surfaceDark,
              child: const Center(
                child: Icon(Icons.play_circle_outline,
                    size: 50, color: AppColors.darkGrey),
              ),
            );
          },
        );
        setState(() {});
      }
    } catch (e) {
      // Handle video loading error silently
      debugPrint('Error loading video: $e');
    }
  }

  @override
  void dispose() {
    _chewieController?.dispose();
    _videoPlayerController?.dispose();
    super.dispose();
  }

  void _navigateToDetail() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => WorkoutDetailScreen(workout: widget.workout),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isFeatured) {
      return _buildFeaturedCard();
    } else {
      return _buildCompactCard();
    }
  }

  Widget _buildFeaturedCard() {
    return Card(
      color: AppColors.surfaceDark,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: _navigateToDetail,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          height: 120, // Fixed height for featured cards
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Featured badge
              Align(
                alignment: Alignment.topRight,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.pink,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Featured',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const Spacer(),

              // Muscle group and difficulty badges
              Row(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getMuscleGroupColor(widget.workout.muscleGroup),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      widget.workout.muscleGroup,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                    decoration: BoxDecoration(
                      color: _getDifficultyColor(widget.workout.difficulty),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      widget.workout.difficulty,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Workout name - main focus
              Text(
                widget.workout.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

              const SizedBox(height: 8),

              // Quick info
              Row(
                children: [
                  _buildSmallInfoChip(
                      icon: Icons.repeat, label: '${widget.workout.sets} sets'),
                  const SizedBox(width: 8),
                  _buildSmallInfoChip(
                      icon: Icons.fitness_center,
                      label: '${widget.workout.reps} reps'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCompactCard() {
    return Card(
      color: AppColors.surfaceDark,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: _navigateToDetail,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          height: 140, // Fixed height for compact cards
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 4),
                      decoration: BoxDecoration(
                        color: _getMuscleGroupColor(widget.workout.muscleGroup),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        widget.workout.muscleGroup,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                    decoration: BoxDecoration(
                      color: _getDifficultyColor(widget.workout.difficulty),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      widget.workout.difficulty,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                        fontWeight: FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.play_circle_outline,
                    color: AppColors.lightBlue,
                    size: 20,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                widget.workout.name,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                widget.workout.description,
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.lightGrey,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 4,
                runSpacing: 4,
                children: [
                  _buildInfoChip(
                      icon: Icons.repeat, label: '${widget.workout.sets} sets'),
                  _buildInfoChip(
                      icon: Icons.fitness_center,
                      label: '${widget.workout.reps} reps'),
                  _buildInfoChip(
                      icon: Icons.timer,
                      label: '${widget.workout.duration} min'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoChip({
    required IconData icon,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.nearBlack,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.darkGrey.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: AppColors.lightGrey),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              color: AppColors.lightGrey,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSmallInfoChip({
    required IconData icon,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
      decoration: BoxDecoration(
        color: AppColors.nearBlack,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.darkGrey.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 10, color: AppColors.lightGrey),
          const SizedBox(width: 3),
          Text(
            label,
            style: const TextStyle(
              fontSize: 8,
              color: AppColors.lightGrey,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Color _getMuscleGroupColor(String muscleGroup) {
    switch (muscleGroup.toLowerCase()) {
      case 'chest':
        return Colors.red;
      case 'back':
        return AppColors.lightBlue;
      case 'legs':
        return Colors.green;
      case 'shoulders':
        return Colors.orange;
      case 'arms':
        return Colors.purple;
      case 'core':
        return Colors.teal;
      default:
        return Colors.grey;
    }
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty.toLowerCase()) {
      case 'beginner':
        return Colors.green;
      case 'intermediate':
        return Colors.orange;
      case 'advanced':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
