import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  Future<Database> initDB() async {
    String path = await getDatabasesPath();
    String dbName = 'tratamento_t';

    String dbPath = join(path, dbName);
    print(dbPath);
    var db = await openDatabase(dbPath, version: 1, onCreate: onCreate);
    return db;
  }

  Future<void> onCreate(Database db, int version) async {
    String sql = '''CREATE TABLE Tratamento (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    titulo TEXT NOT NULL,
    descricao TEXT NOT NULL,
    icone TEXT
    );''';

    await db.execute(sql);

    // Inserindo os 6 tratamentos
    sql = "INSERT INTO Tratamento (titulo, descricao, icone) VALUES ('Cirurgia', 'Para tumores em estágio inicial.', 'medical_services');";
    await db.execute(sql);

    sql = "INSERT INTO Tratamento (titulo, descricao, icone) VALUES ('Radioterapia', 'Utiliza radiação de alta energia para matar as células cancerosas.', 'radio');";
    await db.execute(sql);

    sql = "INSERT INTO Tratamento (titulo, descricao, icone) VALUES ('Quimioterapia', 'Uso de medicamentos para combater o câncer.', 'medication');";
    await db.execute(sql);

    sql = "INSERT INTO Tratamento (titulo, descricao, icone) VALUES ('Imunoterapia', 'Estimula o sistema imunológico a combater o câncer.', 'health_and_safety');";
    await db.execute(sql);

    sql = "INSERT INTO Tratamento (titulo, descricao, icone) VALUES ('Terapia-Alvo', 'Tratamento direcionado a proteínas específicas no tumor.', 'target');";
    await db.execute(sql);

    sql = "INSERT INTO Tratamento (titulo, descricao, icone) VALUES ('Cuidados Paliativos', 'Para aliviar sintomas e melhorar a qualidade de vida.', 'favorite');";
    await db.execute(sql);
  }

  Future<List<Map<String, dynamic>>> getAllTratamentos() async {
    final Database db = await initDB();
    return await db.query('Tratamento');
  }
}