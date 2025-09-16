abstract class IDatabase {
  //CRUD:
  Future<List<dynamic>> getList();
  Future<dynamic> getById(String id);
  Future<void> create(Object data);
  Future<void> update(String id, Object data);
  Future<void> delete(String id);
}

