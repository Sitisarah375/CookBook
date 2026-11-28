import 'package:flutter/material.dart';
import '../models/recipe.dart';

class RecipeCard extends StatelessWidget {
  final Recipe recipe;
  final VoidCallback onTap;

  const RecipeCard({
    super.key,
    required this.recipe,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                width: double.infinity,
                child: Image.asset(
                  recipe.image,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(
                      child: Icon(Icons.broken_image),
                    );
                  },
                )
              ),
            ),
          ),

          const SizedBox(height: 9),

          Text(
            recipe.category.toUpperCase(),
            style: const TextStyle(
              fontSize: 9,
              letterSpacing: 1,
              color: Color(0xFFB96F83),
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            recipe.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF453B38),
            ),
          ),

          const SizedBox(height: 4),

          Row(
            children: [
              const Icon(
                Icons.access_time,
                size: 13,
                color: Color(0xFF9B8982),
              ),
              const SizedBox(width: 4),
              Text(
                recipe.duration,
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF9B8982),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
