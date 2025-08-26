import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/habit.dart';

class HabitProvider extends ChangeNotifier {
  List<Habit> _habits = [];
  List<Habit> get habits => _habits;

  HabitProvider() {
    loadHabits();
  }

  Future<void> loadHabits() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('habits');
    if (data != null) {
      final List<dynamic> jsonList = json.decode(data);
      _habits = jsonList.map((e) => Habit.fromJson(e)).toList();
      notifyListeners();
    }
  }

  Future<void> saveHabits() async {
    final prefs = await SharedPreferences.getInstance();
    final data = json.encode(_habits.map((e) => e.toJson()).toList());
    await prefs.setString('habits', data);
  }

  void addHabit(Habit habit) {
    _habits.add(habit);
    saveHabits();
    notifyListeners();
  }

  void updateHabit(Habit habit) {
    final idx = _habits.indexWhere((h) => h.id == habit.id);
    if (idx != -1) {
      _habits[idx] = habit;
      saveHabits();
      notifyListeners();
    }
  }

  void completeHabit(String id) {
    final idx = _habits.indexWhere((h) => h.id == id);
    if (idx != -1) {
      final habit = _habits[idx];
      final now = DateTime.now();
      if (habit.lastCompleted == null ||
          !isSameDay(habit.lastCompleted!, now)) {
        habit.streak = (habit.lastCompleted == null ||
                habit.lastCompleted!
                    .add(const Duration(days: 1))
                    .isAtSameMomentAs(now))
            ? habit.streak + 1
            : 1;
      }
      habit.repetitions += 1;
      habit.lastCompleted = now;
      updateHabit(habit);
    }
  }

  bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  void deleteHabit(String id) {
    _habits.removeWhere((h) => h.id == id);
    saveHabits();
    notifyListeners();
  }
}
