class HellStorage {
  static final HellStorage _hellStorage = HellStorage._internal();

  String email = '';
  String classOf = '';
  String major = '';

  factory HellStorage() {
    return _hellStorage;
  }

  HellStorage._internal();
}