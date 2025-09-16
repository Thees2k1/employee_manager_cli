import 'dart:async';

import '../domain/entities/employee.dart';
import 'database.dart';

class EmployeeRepository {
  final bool isAutoSyncEnabled;
  late final Timer _syncTimer;
  final Duration _syncInterval = const Duration(seconds: 5); // Added const

  IDatabase database;
  List<Employee> _allEmployees = [];

  EmployeeRepository({required this.database, this.isAutoSyncEnabled = false}) {
    _initialize();
  }

  void _initialize() {
    if (isAutoSyncEnabled) {
      setupAutoSync();
    }
    fetchFromDatabase();
  }

  void setupAutoSync() {
    _syncTimer = Timer.periodic(
      _syncInterval,
      (tick) => fetchFromDatabase(),
    ); // Corrected call
  }

  Future<void> fetchFromDatabase() async {
    //asynchronous task simulation
    await Future<void>.delayed(Duration.zero);
    final rawData = await database.getList();

    if (rawData is List<Employee>) {
      _allEmployees = rawData;
    }
    //map to entity data
  }

  List<Employee> get employees => _allEmployees; // Explicit type for getter

  void dispose() {
    _syncTimer.cancel();
  }
}
