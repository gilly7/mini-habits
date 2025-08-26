class Habit {
  final String id;
  String name;
  String description;
  int estimatedSeconds;
  String category;
  int repetitions;
  int streak;
  int targetReps;
  DateTime? lastCompleted;

  Habit({
    required this.id,
    required this.name,
    required this.description,
    required this.estimatedSeconds,
    required this.category,
    this.repetitions = 0,
    this.streak = 0,
    this.targetReps = 200,
    this.lastCompleted,
  });

  factory Habit.fromJson(Map<String, dynamic> json) => Habit(
        id: json['id'],
        name: json['name'],
        description: json['description'],
        estimatedSeconds: json['estimatedSeconds'],
        category: json['category'],
        repetitions: json['repetitions'],
        streak: json['streak'],
        targetReps: json['targetReps'],
        lastCompleted: json['lastCompleted'] != null
            ? DateTime.parse(json['lastCompleted'])
            : null,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'estimatedSeconds': estimatedSeconds,
        'category': category,
        'repetitions': repetitions,
        'streak': streak,
        'targetReps': targetReps,
        'lastCompleted': lastCompleted?.toIso8601String(),
      };
}
