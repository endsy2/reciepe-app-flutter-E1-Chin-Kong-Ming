import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/meal.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('favorites.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE favorites (
        idMeal TEXT PRIMARY KEY,
        strMeal TEXT NOT NULL,
        strCategory TEXT,
        strArea TEXT,
        strInstructions TEXT,
        strMealThumb TEXT,
        strTags TEXT,
        strYoutube TEXT,
        ingredients TEXT
      )
    ''');
  }

  Future<void> insertFavorite(Meal meal) async {
    final db = await database;
    await db.insert(
      'favorites',
      {
        'idMeal': meal.idMeal,
        'strMeal': meal.strMeal,
        'strCategory': meal.strCategory,
        'strArea': meal.strArea,
        'strInstructions': meal.strInstructions,
        'strMealThumb': meal.strMealThumb,
        'strTags': meal.strTags,
        'strYoutube': meal.strYoutube,
        'ingredients': _encodeIngredients(meal.ingredients),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> deleteFavorite(String idMeal) async {
    final db = await database;
    await db.delete(
      'favorites',
      where: 'idMeal = ?',
      whereArgs: [idMeal],
    );
  }

  Future<List<Meal>> getFavorites() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('favorites');

    return List.generate(maps.length, (i) {
      return Meal(
        idMeal: maps[i]['idMeal'],
        strMeal: maps[i]['strMeal'],
        strCategory: maps[i]['strCategory'],
        strArea: maps[i]['strArea'],
        strInstructions: maps[i]['strInstructions'],
        strMealThumb: maps[i]['strMealThumb'],
        strTags: maps[i]['strTags'],
        strYoutube: maps[i]['strYoutube'],
        ingredients: _decodeIngredients(maps[i]['ingredients']),
      );
    });
  }

  Future<bool> isFavorite(String idMeal) async {
    final db = await database;
    final result = await db.query(
      'favorites',
      where: 'idMeal = ?',
      whereArgs: [idMeal],
    );
    return result.isNotEmpty;
  }

  String _encodeIngredients(Map<String, String> ingredients) {
    return ingredients.entries.map((e) => '${e.key}:${e.value}').join('|');
  }

  Map<String, String> _decodeIngredients(String encoded) {
    if (encoded.isEmpty) return {};
    return Map.fromEntries(
      encoded.split('|').map((e) {
        final parts = e.split(':');
        return MapEntry(parts[0], parts.length > 1 ? parts[1] : '');
      }),
    );
  }
}
