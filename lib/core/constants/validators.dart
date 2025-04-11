class Validators {
  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return 'Enter email';
    final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(value) ? null : 'Enter valid email';
  }

  static String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) return 'Enter phone number';
    final phoneRegex = RegExp(r'^\+?\d{10,15}$');
    return phoneRegex.hasMatch(value) ? null : 'Enter valid phone number';
  }

  static String? validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) return 'Enter password';
    if (value.length < 6) return 'Password must be 6+ characters';
    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) return "Enter a name";
    if (!RegExp(r'^[a-zA-Z0-9\s]+$').hasMatch(value)) return "Only letters/numbers allowed";
    return null;
  }
}
