
import '../domain/entities/employee.dart';
import 'database.dart';

class InMemoryDatabase extends IDatabase {
  static final List<Employee> employees = [
    Employee(
      pId: '1',
      name: 'John doe',
      dayOfBirth: DateTime.now(),
      employDate: DateTime.now(),
    ),
    Employee(
      pId: '2',
      name: 'Kelvin Nguyen',
      dayOfBirth: DateTime.now(),
      employDate: DateTime.now(),
    ),
  ];

  @override
  Future<List<Employee>> getList() async {
    await Future<void>.delayed(Duration.zero);
    return employees;
  }

  @override
  Future<void> create(Object data) async {
    await Future<void>.delayed(Duration.zero);
    final newData = data as Employee; // Corrected cast

    employees.add(newData);
  }

  @override
  Future<void> delete(String id) async {
    await Future<void>.delayed(Duration.zero);

    employees.removeWhere((e) => e.ceId == id);
  }

  @override
  Future<Employee?> getById(String id) async {
    await Future<void>.delayed(Duration.zero);
    try {
      return employees.firstWhere((e) => e.ceId == id);
    } catch (e) {
      return null; // Handle case where no employee is found
    }
  }

  @override
  Future<void> update(String id, Object data) async {
    final updatedData = data as Employee;

    final index = employees.indexWhere((e) => e.ceId == id);
    if (index != -1) {
      employees[index] = updatedData;
    }
    return Future<void>.delayed(Duration.zero);
  }
}

