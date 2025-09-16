import 'package:job_failed_successfully/core/utils.dart';
import 'package:job_failed_successfully/domain/entities/user.dart';

class Employee extends User {
  String ceId;
  String role;
  final DateTime employDate;
  Employee({
    required this.employDate,
    this.role = 'dev',
    super.avatar,
    required super.dayOfBirth,
    required super.name,
    required super.pId,
  }) : ceId = Utils.instance.generateUID();
}
