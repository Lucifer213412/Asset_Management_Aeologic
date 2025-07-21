// class Validators {
//   static String? validateEmail(String? value) {
//     if (value == null || value.trim().isEmpty) return 'Enter email';
//     final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
//     return emailRegex.hasMatch(value) ? null : 'Enter valid email';
//   }
//
//   static String? validatePhone(String? value) {
//     if (value == null || value.trim().isEmpty) return 'Enter phone number';
//     if(value.length != 10)return "Enter 10 digit number";
//     final phoneRegex = RegExp(r'^\+?\d{10,15}$');
//     return phoneRegex.hasMatch(value) ? null : 'Enter valid phone number';
//   }
//
//   static String? validatePassword(String? value) {
//     if (value == null || value.trim().isEmpty) return 'Enter password';
//     if (value.length < 6) return 'Password must be 6+ characters';
//     return null;
//   }
//
//   static String? validateName(String? value) {
//     if (value == null || value.trim().isEmpty ) return "Enter a name";
//     if (!RegExp(r'^[a-zA-Z0-9\s]+$').hasMatch(value)) return "Only letters/numbers allowed";
//     if (value.length < 3 || value.length > 25) return 'Name must be 3-25 characters';
//     return null;
//   }
//
//   static String? validateInput(String? value, String inputTitle, int length ) {
//     if (value == null || value.trim().isEmpty ) return 'Enter $inputTitle';
//     if (value.length < 25) return '$inputTitle must be $length+ characters';
//     return null;
//   }
//
//   // static String? validateSerialNumber(String? value) {
//   //   if (value == null || value.trim().isEmpty) return 'Serial Number';
//   //   if (value.length < 6) return 'SerialNumber must be 6+ characters';
//   //   return null;
//   // }
// }
class Validators {
  static bool hasLeadingOrTrailingSpaces(String value) {
    return RegExp(r'^\s|\s$').hasMatch(value);
  }


  static String? validateEmail(String? value, {bool emailExists = false}) {
    if (value == null || value.trim().isEmpty) return 'Enter email';
    if (value.trim().startsWith(' ') || value.trim().endsWith(' ')) {
      return 'Email cannot start or end with a space';
    }

    final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) return 'Enter a valid email';

    if (emailExists) return 'Email already exists';
    return null;
  }

  // static String? validateEmail(String? value) {
  //   if (value == null || value.trim().isEmpty) return 'Enter email';
  //   if (hasLeadingOrTrailingSpaces(value)) return 'No spaces allowed at start or end';
  //   final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
  //   return emailRegex.hasMatch(value) ? null : 'Enter valid email';
  // }

  static String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) return 'Enter phone number';
    if (hasLeadingOrTrailingSpaces(value)) return 'No spaces allowed at start or end';
    if (value.length != 10) return 'Enter 10-digit number';
    if (RegExp(r'^0+$').hasMatch(value)) return "Phone number can't be all 0's";
    final phoneRegex = RegExp(r'^\d{10}$');
    return phoneRegex.hasMatch(value) ? null : 'Enter valid phone number';
  }

  static String? validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) return 'Enter password';
    if (hasLeadingOrTrailingSpaces(value)) return 'No spaces allowed at start or end';
    if (value.length < 6) return 'Password must be 6+ characters';
    return null;
  }

  static String? validateName(String? value, String fieldName, int minLength) {
    if (value == null || value.trim().isEmpty) return 'Enter $fieldName';
    if (hasLeadingOrTrailingSpaces(value)) return 'No spaces allowed at start or end';
    if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) return '$fieldName must contain alphabets only';
    if (RegExp(r'^0+$').hasMatch(value)) return '$fieldName cannot be all 0s';
    if (value.length < minLength || value.length > 25) return '$fieldName must be $minLength–25 characters';
    return null;
  }

  static String? validateInput(String? value, String inputTitle, int length) {
    if (value == null || value.trim().isEmpty) return 'Enter $inputTitle';
    if (hasLeadingOrTrailingSpaces(value)) return 'No leading/trailing space';
    if (!RegExp(r'^[a-zA-Z0-9\s]+$').hasMatch(value)) return 'Only letters & numbers';
    if (RegExp(r'^0+$').hasMatch(value)) return 'Cannot be all zeros';
    if (value.length < length) return 'Min $length chars';
    if (value.length > 25) return 'Max 25 chars';
    return null;
  }


// static String? validateSerialNumber(String? value) {
//   if (value == null || value.trim().isEmpty) return 'Enter Serial Number';
//   if (hasLeadingOrTrailingSpaces(value)) return 'No spaces allowed at start or end';
//   if (!RegExp(r'^[a-zA-Z0-9\s]+$').hasMatch(value)) return 'Only letters and numbers allowed';
//   if (RegExp(r'^0+$').hasMatch(value)) return 'Serial Number cannot be all 0s';
//   if (value.length < 3 || value.length > 25) return 'Serial Number must be 3-25 characters';
//   return null;
// }



}
