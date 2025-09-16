class User {
  final String pId;
  final String name;
  final DateTime dayOfBirth;
  final String? avatar;

  const User({
    required this.pId,
    required this.name,
    required this.dayOfBirth,
    this.avatar,
  });

  //copyWith...
  //toString...
  //toJson...
  //fromJson
}
