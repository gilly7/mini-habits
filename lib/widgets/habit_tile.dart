import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/habit.dart';
import '../providers/habit_provider.dart';

class HabitTile extends StatelessWidget {
  final Habit habit;
  const HabitTile({super.key, required this.habit});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HabitProvider>(context, listen: false);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        title: Text(habit.name),
        subtitle: Text(
            '${habit.repetitions} repetitions | ${habit.streak} day streak'),
        trailing: IconButton(
          icon: const Icon(Icons.check_circle_outline),
          onPressed: () => provider.completeHabit(habit.id),
        ),
        onLongPress: () => provider.deleteHabit(habit.id),
      ),
    );
  }
}
