import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/media_item.dart';

class DBHelper {
  static Future<Database> database() async {
    return openDatabase(
      join(await getDatabasesPath(), 'media_vault.db'),
      onCreate: (db, version) {
        return db.execute(
          'CREATE TABLE media(id INTEGER PRIMARY KEY AUTOINCREMENT, url TEXT, type TEXT, lat REAL, lng REAL)',
        );
      },
      version: 1,
    );
  }

  static Future<void> insertMedia(MediaItem item) async {
    final db = await DBHelper.database();
    await db.insert('media', item.toMap());
  }

  static Future<List<MediaItem>> getMedia() async {
    final db = await DBHelper.database();
    final List<Map<String, dynamic>> maps = await db.query('media');
    return List.generate(maps.length, (i) => MediaItem.fromMap(maps[i]));
  }
}