import 'dart:async'; 
import 'dart:io';     
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import '../models/bucket_item.dart'; // --- This is the only model we need ---
import 'package:flutter/foundation.dart' show kIsWeb; 

class DBHelper {
  static final DBHelper instance = DBHelper._init();
  static Database? _database;

  DBHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('bucketlist.db'); // --- Renamed DB ---
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    String path;

    if (kIsWeb) {
      path = filePath;
    } else {
      Directory documentsDirectory = await getApplicationDocumentsDirectory();
      path = join(documentsDirectory.path, filePath);
    }
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  // Create the database table
  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE bucket_items(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        placeName TEXT NOT NULL,
        isVisited INTEGER NOT NULL DEFAULT 0 
      )
    ''');
  }

  // ==========================================================
  // BUCKET LIST - CRUD Methods
  // ==========================================================

  Future<int> addBucketItem(BucketItem item) async {
    final db = await instance.database;
    return await db.insert('bucket_items', item.toMap());
  }

  Future<List<BucketItem>> getBucketItems() async {
    final db = await instance.database;
    // Sort by id descending so newest items are first
    final result = await db.query('bucket_items', orderBy: 'id DESC'); 
    return result.map((json) => BucketItem.fromMap(json)).toList();
  }

  Future<int> updateBucketItem(BucketItem item) async {
    final db = await instance.database;
    return db.update(
      'bucket_items',
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }

  Future<int> deleteBucketItem(int id) async {
    final db = await instance.database;
    return await db.delete('bucket_items', where: 'id = ?', whereArgs: [id]);
  }

  // ==========================================================

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}