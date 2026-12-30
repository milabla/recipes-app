import 'package:flutter/material.dart';
import 'package:lab2_mis_recipes_app/models/meal_summary.dart';
import 'package:lab2_mis_recipes_app/services/favorites_service.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/meal_detail.dart';
import '../services/meal_service.dart';

class MealDetailScreen extends StatefulWidget {
  // Ако mealId е null se vcituva random recept
  final String? mealId;

  const MealDetailScreen({super.key, this.mealId});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final MealService _service = MealService();
  late Future<MealDetail> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.mealId == null
        ? _service.fetchRandomMeal()
        : _service.fetchMealDetail(widget.mealId!);
  }

  Future<void> _openYoutube(String url) async {
    final ok = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
    if (!ok && mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Could not open the link')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.mealId == null ? '🎲 Recipe of the day' : '🍳 Recipe'),
      ),
      body: FutureBuilder<MealDetail>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError || !snapshot.hasData) {
            return const Center(child: Text('Could not load the recipe.'));
          }
          return _buildContent(snapshot.data!);
        },
      ),
    );
  }

  Widget _buildContent(MealDetail meal) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 800),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  meal.thumbnail,
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return const SizedBox(
                      height: 250,
                      child: Center(child: CircularProgressIndicator()),
                    );
                  },
                  errorBuilder: (c, e, s) =>
                      const Icon(Icons.broken_image, size: 80),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                meal.name,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Expanded(child: Text('${meal.category} • ${meal.area}')),
                  ListenableBuilder(
                    listenable: FavoritesService.instance,
                    builder: (context, _) {
                      final isFav = FavoritesService.instance.isFavorite(
                        meal.id,
                      );
                      return TextButton.icon(
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.red,
                        ),
                        icon: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                        ),
                        label: const Text('Favorites'),
                        onPressed: () => FavoritesService.instance.toggle(
                          MealSummary(
                            id: meal.id,
                            name: meal.name,
                            thumbnail: meal.thumbnail,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
              if (meal.youtube.isNotEmpty) ...[
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: () => _openYoutube(meal.youtube),
                  icon: const Icon(Icons.play_circle_fill),
                  label: const Text('Watch on YouTube'),
                ),
              ],
              const SizedBox(height: 20),
              const Text(
                'Ingredients',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ...meal.ingredients.map(
                (i) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text('• ${i.name} - ${i.measure}'),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Instructions',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ...meal.instructions
                  .split(RegExp(r'\r?\n'))
                  .where((line) => line.trim().isNotEmpty)
                  .map((line) {
                    final text = line.trim();
                    final isStep = RegExp(
                      r'^step\s*\d+[:.]?$',
                      caseSensitive: false,
                    ).hasMatch(text);
                    if (isStep) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 12, bottom: 4),
                        child: Text(
                          'S${text.substring(1).toLowerCase()}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      );
                    }
                    return Text(text);
                  }),
            ],
          ),
        ),
      ),
    );
  }
}
