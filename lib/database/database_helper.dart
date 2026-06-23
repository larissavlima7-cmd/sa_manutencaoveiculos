import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sa_manutencaoveiculos/model/manutencao_model.dart';
import 'package:sa_manutencaoveiculos/model/veiculo_model.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();

  DatabaseHelper._internal();
  factory DatabaseHelper()=> _instance;

  Database? _database;

  Future<Database>get database async{
    if(_database != null) return _database!;
    _database = await _initDb();
    return _database!;
  }

   Future<Database> _initDb() async{
    //pegar o armazenamento do banco
    String path = join(await getDatabasesPath(), "manutencaoveiculos.db");
    return await openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async{
        await db.execute(
          '''CREATE TABLE veiculos(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          marca TEXT, modelo TEXT,
          ano INT,
          placa TEXT,
          kmInicial INT)''');
        await db.execute(
          '''CREATE TABLE manutencao(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          veiculoId INTEGER,
          tipoServico TEXT,
          data TEXT,
          kmManutencao INT,
          custo DOUBLE,
          obs TEXT,
          FOREIGN KEY(veiculoId) REFERENCES veiculos(id) ON DELETE CASCADE)''');
      },
      onConfigure: (db) async => await db.execute("PRAGMA foreign_keys = ON"), //delete on CASCADE
    );
  }


  //Métodos CRUD Simplificados
  //inserir veiculos no BD
  Future<int> inserirVeiculo(Veiculo veiculo) async => (await database).insert("veiculos", veiculo.toMap());
 
  // Listar Veiculos do BD
  Future<List<Veiculo>> getVeiculo() async{
    final List<Map<String,dynamic>> maps = await (await database).query("veiculos", orderBy: "marca ASC");
    return List.generate(maps.length, (e) => Veiculo.fromMap(maps[e]));
  }


  //InserirManutencoes
  Future<int> inserirManutencao(Manutencao m) async => (await database).insert("manutencao", m.toMap());


  //Get Manutenções por Veiculo
  Future<List<Manutencao>> getManutencaoPorVeiculo(int veiculoId) async {
    final List<Map<String,dynamic>> maps = await (await database).query("manutencao", where: "veiculoId = ?", whereArgs: [veiculoId], orderBy: "data DESC");
    return List.generate(maps.length, (e) => Manutencao.fromMap(maps[e]));
  }


}