# Quick Setup Guide

## Before Running the App

### 1. Generate Your GUID
1. Visit https://www.guidgenerator.com/
2. Copy the generated GUID (e.g., `d443dd4e-ac1d-4d5e-9885-cf05682f0ab9`)

### 2. Update API Configuration
1. Open `lib/services/api_service.dart`
2. Find line 8:
   ```dart
   static const String dbName = 'd443dd4e-ac1d-4d5e-9885-cf05682f0ab9';
   ```
3. Replace with your GUID:
   ```dart
   static const String dbName = 'YOUR-GUID-HERE';
   ```

### 3. Install Dependencies
```bash
flutter pub get
```

### 4. Run the App
```bash
flutter run
```

## Troubleshooting

### If you get API errors:
- Make sure you replaced the GUID in `api_service.dart`
- Check your internet connection
- Verify the API is accessible: https://meal-db-sandy.vercel.app/meals

### If you get build errors:
- Run `flutter clean`
- Run `flutter pub get`
- Try running again

### If images don't load:
- Check internet connection
- Images are cached after first load

## Testing the App

1. **Onboarding**: Swipe through 3 intro screens
2. **Home Screen**: 
   - See random meal suggestion
   - Browse popular meals
   - Tap categories to see filtered meals
   - View cuisines
3. **Explore Screen**: 
   - Tap category chips to filter
   - Browse filtered meals
4. **Meal Details**: 
   - Tap any meal card
   - View full recipe
   - Tap heart icon to favorite
5. **Favorites**: 
   - Navigate to Favorites tab
   - See saved meals
   - Favorites persist after app restart

## Project Score Checklist (15 points)

### Features (10 points)
- ✅ Onboarding screens (1 point)
- ✅ Home screen with all sections (3 points)
- ✅ Explore screen with filters (2 points)
- ✅ Meal detail screen (2 points)
- ✅ Favorites with local storage (2 points)

### Technical Implementation (5 points)
- ✅ Dart & Flutter (1 point)
- ✅ Riverpod state management (2 points)
- ✅ Async/await & FutureBuilder (1 point)
- ✅ SQLite local database (1 point)

## Key Files to Review

1. **State Management**: `lib/providers/meal_provider.dart`
2. **API Integration**: `lib/services/api_service.dart`
3. **Local Database**: `lib/database/database_helper.dart`
4. **Main Screens**: `lib/screens/`
5. **Models**: `lib/models/`

Good luck with your lab! 🚀
