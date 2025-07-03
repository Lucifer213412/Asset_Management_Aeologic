class Validators {
  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return 'Enter email';
    final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(value) ? null : 'Enter valid email';
  }

  static String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) return 'Enter phone number';
    if(value.length != 10)return "Enter 10 digit number";
    final phoneRegex = RegExp(r'^\+?\d{10,15}$');
    return phoneRegex.hasMatch(value) ? null : 'Enter valid phone number';
  }

  static String? validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) return 'Enter password';
    if (value.length < 6) return 'Password must be 6+ characters';
    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty ) return "Enter a name";
    if (!RegExp(r'^[a-zA-Z0-9\s]+$').hasMatch(value)) return "Only letters/numbers allowed";
    if (value.length < 3 || value.length > 25) return 'Name must be 3-25 characters';
    return null;
  }

  static String? validateInput(String? value, String inputTitle, int length ) {
    if (value == null || value.trim().isEmpty ) return 'Enter $inputTitle';
    if (value.length < 25) return '$inputTitle must be $length+ characters';
    return null;
  }

  // static String? validateSerialNumber(String? value) {
  //   if (value == null || value.trim().isEmpty) return 'Serial Number';
  //   if (value.length < 6) return 'SerialNumber must be 6+ characters';
  //   return null;
  // }
}
