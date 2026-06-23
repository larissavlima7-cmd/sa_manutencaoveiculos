import 'package:sa_manutencaoveiculos/database/database_helper.dart';
import 'package:sa_manutencaoveiculos/model/veiculo_model.dart';

class VeiculoController {
  final _dbHelper = DatabaseHelper();

  Future<int> createVeiculo(Veiculo veiculo) async{
    return _dbHelper.inserirVeiculo(veiculo);
  }

  Future<List<Veiculo>> readVeiculo() async => _dbHelper.getVeiculo();
}
