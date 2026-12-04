
import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../database/database_helper.dart';

class AuthService {
  final dbHelper = DatabaseHelper.instance;

  String hashPassword(String password) {
    return sha256.convert(
      utf8.encode(password),
    ).toString();
  }

  Future<void> register(
      String email,
      String password,
      ) async {
    final db = await dbHelper.database;

    final cleanEmail = email.trim().toLowerCase();

    if (cleanEmail.isEmpty || password.isEmpty) {
      throw Exception('Email aur password required hai');
    }

    final existingUser = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [cleanEmail],
    );

    if (existingUser.isNotEmpty) {
      throw Exception('Ye email pehle se registered hai');
    }

    await db.insert('users', {
      'email': cleanEmail,
      'password': hashPassword(password),
    });
  }

  Future<void> login(
      String email,
      String password,
      ) async {
    final db = await dbHelper.database;

    final cleanEmail = email.trim().toLowerCase();

    final result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [
        cleanEmail,
        hashPassword(password),
      ],
    );

    if (result.isEmpty) {
      throw Exception('Email ya password galat hai');
    }

    final prefs = await SharedPreferences.getInstance();

    await prefs.setInt(
      'user_id',
      result.first['id'] as int,
    );
  }

  Future<int?> getCurrentUserId() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getInt('user_id');
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove('user_id');
  }
}
