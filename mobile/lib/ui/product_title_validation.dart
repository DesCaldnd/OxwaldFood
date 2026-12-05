bool isValidProductTitle(String value) {
  final title = value.trim();
  return title.isNotEmpty && !RegExp(r'^\d+$').hasMatch(title);
}
