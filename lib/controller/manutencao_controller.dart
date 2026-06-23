import 'package:sa_manutencaoveiculos/database/database_helper.dart';
import 'package:sa_manutencaoveiculos/model/manutencao_model.dart';

class ManutencaoController {
  final _dbHelper = DatabaseHelper();

  Future<bool> salvarManutencao(Manutencao m) async{
    await _dbHelper.inserirManutencao(m);
    return true;
  }

  Future<List<Manutencao>> listarManutencao(int veiculoId) async => await _dbHelper.getManutencaoPorVeiculo(veiculoId);
}