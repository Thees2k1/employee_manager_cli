import 'package:job_failed_successfully/data/database.dart';
import 'package:job_failed_successfully/data/employee_repository.dart';
import 'package:job_failed_successfully/data/in_memory_database.dart';
import 'package:job_failed_successfully/domain/interactor/user_interactor.dart';
import 'package:job_failed_successfully/presentation/commands.dart';

void main() async {
  final IDatabase database = InMemoryDatabase();
  final EmployeeRepository employeeRepository = EmployeeRepository(
    database: database,
  );
  final UserInteractor userInteractor = UserInteractor(employeeRepository);

  await listingAllCompanyEmployees(
    interactor: userInteractor,
    retryIfEmpty: true,
  );
}

