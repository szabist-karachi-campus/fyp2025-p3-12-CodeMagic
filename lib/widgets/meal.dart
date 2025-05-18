enum Complexity {
  simple,
  challenging,
  hard,
}

class Meal {
  const Meal({
    required this.id,
    required this.categories,
    required this.title,
    required this.imageUrl,
    required this.theory,
    required this.details,
    required this.duration,
    required this.complexity,
    required this.videoUrl,
  });

  final String id;
  final List<String> categories;
  final String title;
  final String imageUrl;
  final List<String> theory;
  final List<String> details;

  final int duration;
  final Complexity complexity;
  final String videoUrl;
}
