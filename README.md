# Recipes App

A Flutter application for browsing recipes, built on top of the [TheMealDB](https://www.themealdb.com/api.php) API. Developed as Lab Exercise 2 for the Mobile Information Systems course.

## Features

- **Categories** - a list of all meal categories with an image, name and short description, with search.
- **Meals by category** - tapping a category opens a grid of meals from that category, with search.
- **Recipe details** - image, name, ingredients with measures, instructions and a YouTube link (when available).
- **Random recipe** - a button in the app bar that opens a random recipe with all details.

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
  services/    meal_service (all API calls)
  screens/     categories_screen, meals_screen, meal_detail_screen
  widgets/     category_card, meal_grid_item, search_field
```

## Packages

- [`http`](https://pub.dev/packages/http) - network requests
- [`url_launcher`](https://pub.dev/packages/url_launcher) - opening YouTube links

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

