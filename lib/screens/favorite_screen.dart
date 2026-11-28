
import 'package:flutter/material.dart';

import '../data/recipe_data.dart';
import '../services/favorite_service.dart';
import '../widgets/recipe_card.dart';
import 'detail_screen.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  Future<void> refreshPage() async {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF8FA),
        elevation: 0,
        title: const Text(
          'My Favorites',
          style: TextStyle(
            color: Color(0xFFD65B87),
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
      ),
      body: FutureBuilder<List<int>>(
        future: FavoriteService.getFavorites(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFFD65B87),
              ),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text('Failed to load favorites.'),
            );
          }

          final favoriteIds = snapshot.data ?? [];

          final favoriteRecipes = recipes
              .where((recipe) => favoriteIds.contains(recipe.id))
              .toList();

          if (favoriteRecipes.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(
                    Icons.favorite_border,
                    size: 75,
                    color: Color(0xFFF8BBD0),
                  ),
                  SizedBox(height: 15),
                  Text(
                    'No Favorites Yet',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFD65B87),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Save your favorite recipes here!',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: favoriteRecipes.length,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.72,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
            ),
            itemBuilder: (context, index) {
              final recipe = favoriteRecipes[index];

              return RecipeCard(
                recipe: recipe,
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailScreen(
                        recipe: recipe,
                      ),
                    ),
                  );

                  if (!mounted) return;
                  refreshPage();
                },
              );
            },
          );
        },
      ),
    );
  }
}
