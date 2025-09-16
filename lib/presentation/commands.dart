import '../domain/interactor/user_interactor.dart';
import 'employee_list_item.dart';

Future<void> listingAllCompanyEmployees({
  required UserInteractor interactor,
  bool retryIfEmpty = false,
}) async {
  final employees = interactor.getList();
  if (employees.isEmpty) {
    print('No data found.');

    if (retryIfEmpty) {
      print('Refetching data...');

      await interactor.employeeRepository.fetchFromDatabase();
      listingAllCompanyEmployees(interactor: interactor);
    }
    return;
  }

  _printData(employees);
}

void _printData(List<EmployeeListItem> data) {
  for (var e in data) {
    print('-----');
    print('Name: ${e.fullname}');
    print('Years of Work: ${e.yearsOfWork}');
  }
}

