
import 'dart:math';

class Utils {
  const Utils._();
  static final Utils _instance = const Utils._();
  static Utils get instance => _instance;

  String generateUID() {
    return "CEID_${Random().nextInt(100).toString}_${DateTime.now()}";
  }
}
