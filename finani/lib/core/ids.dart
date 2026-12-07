String generateId() {
  final timestamp = DateTime.now().millisecondsSinceEpoch;
  final random = (timestamp * 1000 + (DateTime.now().microsecond % 1000))
      .toString();
  return random;
}
