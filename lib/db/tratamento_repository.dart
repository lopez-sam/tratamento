import '../domain/tratamento_model.dart';
import 'db_helper.dart';

class TratamentoRepository {
  final DBHelper _dbHelper = DBHelper();

  Future<List<Tratamento>> getAllTratamentos() async {
    final List<Map<String, dynamic>> maps = await _dbHelper.getAllTratamentos();
    return List.generate(maps.length, (i) {
      return Tratamento.fromMap(maps[i]);
    });
  }
}