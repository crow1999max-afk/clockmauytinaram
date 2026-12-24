import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class UserData extends ChangeNotifier {
  String _name = 'المستخدم';
  int _dailyStepsGoal = 10000;
  int _dailyWaterGoal = 8;
  int _sleepHoursGoal = 8;
  double _weight = 70;
  double _height = 170;
  int _age = 25;
  String _gender = 'ذكر';
  List<Map<String, dynamic>> _healthLog = [];
  List<Map<String, dynamic>> _scheduleItems = [];
  List<Map<String, dynamic>> _mealPlans = [];

  String get name => _name;
  int get dailyStepsGoal => _dailyStepsGoal;
  int get dailyWaterGoal => _dailyWaterGoal;
  int get sleepHoursGoal => _sleepHoursGoal;
  double get weight => _weight;
  double get height => _height;
  int get age => _age;
  String get gender => _gender;
  List<Map<String, dynamic>> get healthLog => _healthLog;
  List<Map<String, dynamic>> get scheduleItems => _scheduleItems;
  List<Map<String, dynamic>> get mealPlans => _mealPlans;

  double get bmi => _weight / ((_height / 100) * (_height / 100));

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _name = prefs.getString('name') ?? 'المستخدم';
    _dailyStepsGoal = prefs.getInt('dailyStepsGoal') ?? 10000;
    _dailyWaterGoal = prefs.getInt('dailyWaterGoal') ?? 8;
    _sleepHoursGoal = prefs.getInt('sleepHoursGoal') ?? 8;
    _weight = prefs.getDouble('weight') ?? 70;
    _height = prefs.getDouble('height') ?? 170;
    _age = prefs.getInt('age') ?? 25;
    _gender = prefs.getString('gender') ?? 'ذكر';

    final healthLogStr = prefs.getString('healthLog');
    if (healthLogStr != null) {
      _healthLog = List<Map<String, dynamic>>.from(json.decode(healthLogStr));
    }

    final scheduleStr = prefs.getString('scheduleItems');
    if (scheduleStr != null) {
      _scheduleItems = List<Map<String, dynamic>>.from(json.decode(scheduleStr));
    }

    final mealStr = prefs.getString('mealPlans');
    if (mealStr != null) {
      _mealPlans = List<Map<String, dynamic>>.from(json.decode(mealStr));
    }

    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', _name);
    await prefs.setInt('dailyStepsGoal', _dailyStepsGoal);
    await prefs.setInt('dailyWaterGoal', _dailyWaterGoal);
    await prefs.setInt('sleepHoursGoal', _sleepHoursGoal);
    await prefs.setDouble('weight', _weight);
    await prefs.setDouble('height', _height);
    await prefs.setInt('age', _age);
    await prefs.setString('gender', _gender);
    await prefs.setString('healthLog', json.encode(_healthLog));
    await prefs.setString('scheduleItems', json.encode(_scheduleItems));
    await prefs.setString('mealPlans', json.encode(_mealPlans));
  }

  void updateProfile({String? name, double? weight, double? height, int? age, String? gender}) {
    if (name != null) _name = name;
    if (weight != null) _weight = weight;
    if (height != null) _height = height;
    if (age != null) _age = age;
    if (gender != null) _gender = gender;
    _save();
    notifyListeners();
  }

  void updateGoals({int? steps, int? water, int? sleep}) {
    if (steps != null) _dailyStepsGoal = steps;
    if (water != null) _dailyWaterGoal = water;
    if (sleep != null) _sleepHoursGoal = sleep;
    _save();
    notifyListeners();
  }

  void addHealthLog(Map<String, dynamic> entry) {
    _healthLog.insert(0, entry);
    if (_healthLog.length > 100) _healthLog.removeLast();
    _save();
    notifyListeners();
  }

  void addScheduleItem(Map<String, dynamic> item) {
    _scheduleItems.add(item);
    _save();
    notifyListeners();
  }

  void removeScheduleItem(int index) {
    _scheduleItems.removeAt(index);
    _save();
    notifyListeners();
  }

  void addMealPlan(Map<String, dynamic> meal) {
    _mealPlans.add(meal);
    _save();
    notifyListeners();
  }

  void removeMealPlan(int index) {
    _mealPlans.removeAt(index);
    _save();
    notifyListeners();
  }
}
