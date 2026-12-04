import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

Future<void> initPlatformDatabase() async {}

Future<String> resolveDatabasePath(String fileName) async {
  final dbPath = await getDatabasesPath();
  return join(dbPath, fileName);
}
