// kotlin take function
extension Take on String {
  String take(int count) {
    if (length < count) {
      return this;
    }
    return substring(0, count);
  }
}