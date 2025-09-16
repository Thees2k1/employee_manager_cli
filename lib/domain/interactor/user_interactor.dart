import '../../data/employee_repository.dart';
import '../../presentation/employee_list_item.dart';

class UserInteractor {
  final EmployeeRepository employeeRepository;
  const UserInteractor(this.employeeRepository);

  List<EmployeeListItem> getList() {
    final employees = employeeRepository.employees;
    if (employees.isNotEmpty) {
      return employees
          .map(
            (e) => EmployeeListItem(
              fullname: e.name,
              yearsOfWork: (e.employDate.year - e.dayOfBirth.year).toString(),
            ),
          )
          .toList();
    }
    return [];
  }
}
