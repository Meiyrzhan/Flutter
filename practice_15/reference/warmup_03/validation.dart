String? validateName(String? value) {
  if (value == null || value.trim().isEmpty) return 'Enter a name';
  return null;
}

String? validateEmail(String? value) {
  if (value == null || !RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(value.trim())) {
    return 'Enter a valid email';
  }
  return null;
}
