import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';

class TaskProvider extends ChangeNotifier {
  List<Task> _tasks = [];
  String _filterCategory = 'all';
  
  List<Task> get tasks {
    if (_filterCategory == 'all') {
      return _tasks;
    }
    return _tasks.where((task) => task.category == _filterCategory).toList();
  }
  
  List<Task> get completedTasks => _tasks.where((task) => task.isCompleted).toList();
  List<Task> get pendingTasks => _tasks.where((task) => !task.isCompleted).toList();
  
  String get filterCategory => _filterCategory;
  
  int get completedCount => completedTasks.length;
  int get pendingCount => pendingTasks.length;
  int get totalCount => _tasks.length;
  
  TaskProvider() {
    loadTasks();
  }
  
  Future<void> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final tasksJson = prefs.getString('tasks');
    
    if (tasksJson != null) {
      final List<dynamic> decoded = json.decode(tasksJson);
      _tasks = decoded.map((item) => Task.fromJson(item)).toList();
      notifyListeners();
    }
  }
  
  Future<void> saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final tasksJson = json.encode(_tasks.map((task) => task.toJson()).toList());
    await prefs.setString('tasks', tasksJson);
  }
  
  void addTask(Task task) {
    _tasks.insert(0, task);
    saveTasks();
    notifyListeners();
  }
  
  void updateTask(Task task) {
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      _tasks[index] = task;
      saveTasks();
      notifyListeners();
    }
  }
  
  void deleteTask(String id) {
    _tasks.removeWhere((task) => task.id == id);
    saveTasks();
    notifyListeners();
  }
  
  void toggleTaskCompletion(String id) {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index != -1) {
      _tasks[index] = _tasks[index].copyWith(isCompleted: !_tasks[index].isCompleted);
      saveTasks();
      notifyListeners();
    }
  }
  
  void setFilter(String category) {
    _filterCategory = category;
    notifyListeners();
  }
  
  void clearCompleted() {
    _tasks.removeWhere((task) => task.isCompleted);
    saveTasks();
    notifyListeners();
  }
}
