# UST Gym App Demo

## How to Test the Application

### 1. Running the App

```bash
cd ustgym
flutter run
```

### 2. Home Page Features to Test

#### Today's Workouts Section

- **Expandable Workout Cards**: Tap the expand arrow (▼) on any workout card to see:
  - Video player (placeholder - will show error for demo URLs)
  - Form instructions
  - Tips for maximum results
- **Muscle Group Colors**: Each workout is color-coded by muscle group
- **Difficulty Badges**: Green for beginner, orange for intermediate, red for advanced

#### Beginner Course Activation

- The app shows a blue notification box for beginner members
- Message: "Your beginner course is now active! Contact your trainer to get your personalized workout plan."

#### Meals & Supplements Section

- **Meal Cards**: Show nutritional information with timing
- **Supplement Cards**: Marked with orange "SUPPLEMENT" badge
- **Detailed View**: Tap the info icon (ℹ️) on any meal/supplement to see:
  - Full nutritional breakdown
  - Ingredients list
  - Preparation instructions
  - Timing information

#### Progress Tracking

- **Attendance Rate**: Shows percentage of days attended
- **Workout Completion**: Weekly workout completion progress
- **Body Metrics**: Weight and height display
- **Progress Bars**: Visual representation of progress

### 3. Navigation

- **Bottom Navigation Bar**: Switch between 4 main sections:
  - 🏠 Home (fully implemented)
  - 🏋️ Workouts (placeholder)
  - 🛒 Shop (placeholder)
  - ⚙️ Settings (placeholder)

### 4. Mock Data Used

The app currently uses mock data for demonstration:

#### User Profile

- Name: John Doe
- Membership Type: Beginner
- Weight: 70.0 kg
- Height: 175.0 cm

#### Sample Workouts

1. **Push-ups** (Chest, Beginner)

   - 3 sets × 10 reps
   - 5 minutes duration
   - Video guide included

2. **Squats** (Legs, Beginner)

   - 3 sets × 15 reps
   - 8 minutes duration
   - Video guide included

3. **Plank** (Core, Beginner)
   - 3 sets × 1 rep (30 seconds each)
   - 30 seconds duration
   - Video guide included

#### Sample Meals

1. **Protein Oatmeal Bowl** (Breakfast)

   - 350 calories
   - 25g protein, 45g carbs, 12g fats
   - Timing: 7:00 AM

2. **Grilled Chicken Salad** (Lunch)
   - 280 calories
   - 35g protein, 8g carbs, 15g fats
   - Timing: 12:30 PM

#### Sample Supplements

1. **Whey Protein** (Post-workout)

   - 120 calories
   - 24g protein
   - Timing: Immediately after workout

2. **Multivitamin** (Daily)
   - 0 calories
   - Timing: With breakfast

### 5. Expected Behaviors

#### Video Player

- Videos will show loading errors (expected for demo URLs)
- In production, these would be real workout demonstration videos

#### Interactive Elements

- All cards are clickable and expandable
- Progress bars show realistic calculations
- Color coding helps identify different types of content

#### Responsive Design

- App adapts to different screen sizes
- Cards have proper spacing and padding
- Text is readable on all devices

### 6. Future Enhancements

- Real video integration
- Backend API connection
- User authentication
- Trainer admin panel
- Real-time data synchronization
- Push notifications
- Social features

### 7. Technical Notes

- Built with Flutter 3.5.0+
- Uses Material Design 3
- Implements proper state management patterns
- Follows Flutter best practices
- No linter errors or warnings

---

**Note**: This is a demonstration version. All data is mock data and videos are placeholder URLs. The app structure is production-ready and can be easily connected to a real backend.
