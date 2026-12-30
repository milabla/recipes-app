# Recipes App

A Flutter application for browsing recipes, built on top of the [TheMealDB](https://www.themealdb.com/api.php) API. Developed as Lab Exercises 2 and 3 for the Mobile Information Systems course.

## Features

- **Categories** - a list of all meal categories with an image, name and short description, with search.
- **Meals by category** - tapping a category opens a grid of meals from that category, with search.
- **Recipe details** - image, name, ingredients with measures, instructions and a YouTube link (when available).
- **Random recipe** - a button in the app bar that opens a random recipe with all details.
- **Favorites (Lab 3)** - a heart on every meal card and a "Favorites" button on the recipe details screen add or remove a recipe. The "Favorites" button in the app bar opens a screen with all favorite recipes.
- **Firebase (Lab 3)** - the project is registered in the Firebase console and connected with FlutterFire.
- **Notifications (Lab 3)** - push notifications through Firebase Cloud Messaging remind the user to open the app and see the recipe of the day. Tapping the notification (or "Open" when the app is in the foreground) opens a random recipe.

## API endpoints

| Purpose | Endpoint |
| --- | --- |
| Categories | `categories.php` |
| Meals by category | `filter.php?c={category}` |
| Search meals | `search.php?s={query}` |
| Recipe details | `lookup.php?i={id}` |
| Random recipe | `random.php` |

Base URL: `https://www.themealdb.com/api/json/v1/1/`

## Project structure

```
lib/
  main.dart
  models/      category, meal_summary, meal_detail
  services/    meal_service (all API calls), favorites_service, notification_service
  screens/     categories_screen, meals_screen, meal_detail_screen
  widgets/     category_card, meal_grid_item, search_field
```

## Packages

- [`http`](https://pub.dev/packages/http) - network requests
- [`url_launcher`](https://pub.dev/packages/url_launcher) - opening YouTube links
- [`firebase_core`](https://pub.dev/packages/firebase_core) - Firebase initialization
- [`firebase_messaging`](https://pub.dev/packages/firebase_messaging) - push notifications (FCM)

## Getting started

```
flutter pub get
flutter run
```

On Windows, Developer Mode must be enabled to build projects that use plugins.

## Screenshots

### Categories and meals

| Categories | Searching categories | Meals in a category |
| --- | --- | --- |
| <img src="screenshots/categories.png" width="260" height="480"> | <img src="screenshots/categories_search.png" width="260" height="480"> | <img src="screenshots/meals_beef.png" width="260" height="480"> |

### Recipe details

| Recipe with YouTube link | Ingredients and instructions | Another recipe |
| --- | --- | --- |
| <img src="screenshots/recipe_top.png" width="260" height="480"> | <img src="screenshots/recipe_instructions.png" width="260" height="480"> | <img src="screenshots/recipe_soup.png" width="260" height="480"> |

## Lab 3 screenshots

All screenshots below are from Lab 3 (favorites, Firebase and notifications).

### Favorites

| Categories with the Favorites button | Meals in a category | A recipe added to favorites |
| --- | --- | --- |
| <img src="screenshots/mis_3_fave_deafult.png" width="260" height="494"> | <img src="screenshots/mis_3_beef_fave.png" width="260" height="494"> | <img src="screenshots/mis_3_beef_fave_stisnato.png" width="260" height="494"> |

| Recipe details | Recipe added to favorites | Favorites screen |
| --- | --- | --- |
| <img src="screenshots/mis_3_details_fave.png" width="260" height="494"> | <img src="screenshots/mis_3_details_fave_kliknato.png" width="260" height="494"> | <img src="screenshots/mis_3_fave_stranata.png" width="260" height="494"> |

### Firebase notifications

| Message composed in the Firebase console | Notification received | Notification while the app is open |
| --- | --- | --- |
| <img src="screenshots/mis_3_firebase.png" width="260" height="494"> | <img src="screenshots/mis_3_notification.png" width="260" height="494"> | <img src="screenshots/mis_3_notification_vo_App.png" width="260" height="494"> |

| Random recipe of the day opened from the notification | Daily schedule (topic `daily_recipe`, 1:00 PM) | Review before publishing the campaign |
| --- | --- | --- |
| <img src="screenshots/mis_3_randomRecipe.png" width="260" height="494"> | <img src="screenshots/mis_3_firebase_vreme.png" width="260" height="494"> | <img src="screenshots/mis_3_firebase_review.png" width="260" height="494"> |
