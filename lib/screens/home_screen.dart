import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/habit_provider.dart';
import '../models/habit.dart';
import '../widgets/habit_tile.dart';
import '../widgets/add_habit_dialog.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final habits = context.watch<HabitProvider>().habits;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini Habits'),
        actions: [
          IconButton(
            icon: const Icon(Icons.analytics),
            onPressed: () {
              // TODO: Navigate to analytics screen
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // TODO: Navigate to settings screen
            },
          ),
        ],
      ),
      body: habits.isEmpty
          ? const Center(child: Text('No habits yet. Add one!'))
          : ListView.builder(
              itemCount: habits.length,
              itemBuilder: (ctx, i) => HabitTile(habit: habits[i]),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showDialog(
          context: context,
          builder: (ctx) => const AddHabitDialog(),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
