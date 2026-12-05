import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:oxwaldfood/data/local/local_db.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  test(
    'upgrade from v1 adds semi-finished category and preserves data',
    () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'oxwaldfood_db_upgrade_',
      );
      final dbPath = p.join(tempDir.path, 'oxwaldfood.db');
      final v1 = await openDatabase(
        dbPath,
        version: 1,
        onCreate: (db, version) async {
          await db.execute('''
          CREATE TABLE categories (
            id TEXT PRIMARY KEY,
            slug TEXT NOT NULL,
            title_ru TEXT NOT NULL,
            requires_chestny_znak INTEGER NOT NULL DEFAULT 0,
            expiry_policy TEXT NOT NULL DEFAULT 'packageDate',
            freeze_policy TEXT NOT NULL DEFAULT 'allowed',
            freeze_note_ru TEXT NOT NULL DEFAULT '',
            shelf_days_fridge INTEGER NOT NULL DEFAULT 7,
            shelf_days_pantry INTEGER NOT NULL DEFAULT 14,
            shelf_days_freezer INTEGER NOT NULL DEFAULT 90,
            after_open_hours INTEGER NOT NULL DEFAULT 72,
            icon_key TEXT NOT NULL DEFAULT 'food',
            default_zone TEXT NOT NULL DEFAULT 'fridge'
          )
        ''');
          await db.execute(
            'CREATE TABLE app_meta (key TEXT PRIMARY KEY, value TEXT NOT NULL)',
          );
          await db.insert('categories', {
            'id': 'cat-user-data',
            'slug': 'user-data',
            'title_ru': 'Пользовательская категория',
          });
          await db.insert('app_meta', {
            'key': 'user_key',
            'value': 'preserved',
          });
        },
      );
      await v1.close();

      final db = LocalDb(customPath: dbPath);
      try {
        await db.init();
        final categories = await db.getCategories();
        expect(categories.any((c) => c.id == 'cat-semi-finished'), isTrue);
        expect(categories.any((c) => c.id == 'cat-user-data'), isTrue);
        expect(await db.getMeta('user_key'), 'preserved');
        expect(await (await db.database).getVersion(), 3);
      } finally {
        await db.close();
        await tempDir.delete(recursive: true);
      }
    },
  );
}
