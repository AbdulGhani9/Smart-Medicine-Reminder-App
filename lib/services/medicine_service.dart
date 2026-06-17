import '../data/database/db_helper.dart';
import '../data/models/medicine_model.dart';

class MedicineService {
  final DBHelper _dbHelper = DBHelper();

  Future<int> addMedicine(Medicine medicine) async {
    return await _dbHelper.insertMedicine(medicine.toMap());
  }

  
  Future<List<Medicine>> getMedicines(String userId) async {
    final data = await _dbHelper.getMedicines(userId);
    return data.map((e) => Medicine.fromMap(e)).toList();
  }

  Future<void> updateMedicine(Medicine medicine) async {
    await _dbHelper.updateMedicine(medicine.id!, medicine.toMap());
  }

  Future<void> deleteMedicine(int id) async {
    await _dbHelper.deleteMedicine(id);
  }
}