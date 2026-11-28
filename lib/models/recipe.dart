class Recipe {
  final int id;
  final String name;
  final String category;
  final String image;
  final String description;
  final String duration;
  final String difficulty;
  final List<String> ingredients;
  final List<String> steps;

  Recipe({
    required this.id,
    required this.name,
    required this.category,
    required this.image,
    required this.description,
    required this.duration,
    required this.difficulty,
    required this.ingredients,
    required this.steps,
  });
}
