import 'package:flutter/material.dart';
import 'dart:async';
import '../models/workout.dart';
import '../theme/app_colors.dart';

class WorkoutTimerWidget extends StatefulWidget {
  final Workout workout;
  final VoidCallback? onWorkoutComplete;

  const WorkoutTimerWidget({
    super.key,
    required this.workout,
    this.onWorkoutComplete,
  });

  @override
  State<WorkoutTimerWidget> createState() => _WorkoutTimerWidgetState();
}

class _WorkoutTimerWidgetState extends State<WorkoutTimerWidget> {
  late Timer _timer;
  late Timer _restTimer;
  int _currentSet = 1;
  int _currentRep = 1;
  int _workoutTimeRemaining = 0;
  int _restTimeRemaining = 0;
  bool _isWorkoutActive = false;
  bool _isRestActive = false;
  bool _isWorkoutComplete = false;

  @override
  void initState() {
    super.initState();
    _workoutTimeRemaining = widget.workout.duration * 60; // Convert to seconds
    _restTimeRemaining = widget.workout.restTime;
  }

  @override
  void dispose() {
    _timer.cancel();
    _restTimer.cancel();
    super.dispose();
  }

  void _startWorkout() {
    setState(() {
      _isWorkoutActive = true;
      _isRestActive = false;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_workoutTimeRemaining > 0) {
          _workoutTimeRemaining--;
        } else {
          _timer.cancel();
          _isWorkoutActive = false;
          _startRest();
        }
      });
    });
  }

  void _startRest() {
    if (_currentSet < widget.workout.sets) {
      setState(() {
        _isRestActive = true;
        _restTimeRemaining = widget.workout.restTime;
      });

      _restTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
        setState(() {
          if (_restTimeRemaining > 0) {
            _restTimeRemaining--;
          } else {
            _restTimer.cancel();
            _isRestActive = false;
            _currentSet++;
            _currentRep = 1;
            _workoutTimeRemaining = widget.workout.duration * 60;
            _startWorkout();
          }
        });
      });
    } else {
      _completeWorkout();
    }
  }

  void _completeWorkout() {
    setState(() {
      _isWorkoutComplete = true;
      _isWorkoutActive = false;
      _isRestActive = false;
    });
    widget.onWorkoutComplete?.call();
  }

  void _pauseWorkout() {
    _timer.cancel();
    setState(() {
      _isWorkoutActive = false;
    });
  }

  void _resumeWorkout() {
    _startWorkout();
  }

  void _nextRep() {
    if (_currentRep < widget.workout.reps) {
      setState(() {
        _currentRep++;
      });
    } else {
      _timer.cancel();
      _isWorkoutActive = false;
      _startRest();
    }
  }

  String _formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.nearBlack,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceDark,
        title: Text(widget.workout.name),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Video Section
          Container(
            height: 250,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.surfaceDark,
              borderRadius: BorderRadius.circular(12),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: double.infinity,
                height: double.infinity,
                color: Colors.black,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.play_circle_outline,
                        size: 64,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        widget.workout.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'YouTube Video Tutorial',
                        style: TextStyle(
                          color: Colors.grey[400],
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.8),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'Video Coming Soon',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Workout Info Section
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Workout Status
                  _buildWorkoutStatus(),
                  const SizedBox(height: 20),

                  // Timer Section
                  _buildTimerSection(),
                  const SizedBox(height: 20),

                  // Rep Counter Section
                  _buildRepCounterSection(),
                  const SizedBox(height: 20),

                  // Workout Details
                  _buildWorkoutDetails(),
                  const SizedBox(height: 20),

                  // Control Buttons
                  _buildControlButtons(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkoutStatus() {
    Color statusColor;
    String statusText;
    IconData statusIcon;

    if (_isWorkoutComplete) {
      statusColor = Colors.green;
      statusText = 'Workout Complete!';
      statusIcon = Icons.check_circle;
    } else if (_isRestActive) {
      statusColor = Colors.orange;
      statusText = 'Rest Time';
      statusIcon = Icons.pause_circle;
    } else if (_isWorkoutActive) {
      statusColor = Colors.red;
      statusText = 'Workout Active';
      statusIcon = Icons.fitness_center;
    } else {
      statusColor = Colors.blue;
      statusText = 'Ready to Start';
      statusIcon = Icons.play_circle;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: statusColor.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(statusIcon, color: statusColor, size: 24),
          const SizedBox(width: 12),
          Text(
            statusText,
            style: TextStyle(
              color: statusColor,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimerSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            _isRestActive ? 'Rest Time' : 'Workout Time',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            _formatTime(
                _isRestActive ? _restTimeRemaining : _workoutTimeRemaining),
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: _isRestActive ? Colors.orange : Colors.red,
            ),
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: _isRestActive
                ? 1 - (_restTimeRemaining / widget.workout.restTime)
                : 1 - (_workoutTimeRemaining / (widget.workout.duration * 60)),
            backgroundColor: Colors.grey[600],
            valueColor: AlwaysStoppedAnimation<Color>(
              _isRestActive ? Colors.orange : Colors.red,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRepCounterSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Set $_currentSet of ${widget.workout.sets}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              Text(
                'Rep $_currentRep of ${widget.workout.reps}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildRepButton('Previous', () {
                if (_currentRep > 1) {
                  setState(() {
                    _currentRep--;
                  });
                }
              }),
              _buildRepButton('Next Rep', _nextRep),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRepButton(String text, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Text(text),
    );
  }

  Widget _buildWorkoutDetails() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Workout Details',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          _buildDetailRow('Sets', '${widget.workout.sets}'),
          _buildDetailRow('Reps per Set', '${widget.workout.reps}'),
          _buildDetailRow('Duration', '${widget.workout.duration} minutes'),
          _buildDetailRow('Rest Time', '${widget.workout.restTime} seconds'),
          _buildDetailRow('Muscle Group', widget.workout.muscleGroup),
          _buildDetailRow('Difficulty', widget.workout.difficulty),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppColors.lightGrey,
              fontSize: 14,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlButtons() {
    if (_isWorkoutComplete) {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () => Navigator.pop(context),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text(
            'Finish Workout',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      );
    }

    return Row(
      children: [
        if (!_isWorkoutActive && !_isRestActive)
          Expanded(
            child: ElevatedButton(
              onPressed: _startWorkout,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Start Workout',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        if (_isWorkoutActive) ...[
          Expanded(
            child: ElevatedButton(
              onPressed: _pauseWorkout,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Pause',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton(
              onPressed: _resumeWorkout,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Resume',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
