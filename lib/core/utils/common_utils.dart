import 'package:flutter/material.dart';

class CommonUtils {
  static const String _emailValidatorRegExp =
      r'^[a-zA-Z0-9+_.]+@[a-zA-Z0-9]+\.[a-zA-Z]+';

  static String? isValidateEmail(String? email) {
    if (email == null || email.isEmpty) {
      return 'Please type your email.';
    }

    if (RegExp(_emailValidatorRegExp).hasMatch(email)) {
      return null;
    } else {
      return 'Please enter a valid email';
    }
  }

  //test boolean
  static  isEmailValid(String? email) {
    if (email == null || email.isEmpty) {
      return 'Please type your email.';
    }

    if (RegExp(_emailValidatorRegExp).hasMatch(email)) {
      return null;
    } else {
      return 'Enter a valid email';
    }
  }

  static String? isValidInput(String? input) {
    if (input == null || input.isEmpty) {
      return 'Required Field';
    } else {
      return null;
    }
  }

  static String? isValidInputName(String? input) {
    if (input == null || input.isEmpty) {
      return 'Please Type Your Name';
    } else if (!RegExp(r'^[a-zA-Zء-ي\s]+$').hasMatch(input)) {
      return 'Name  Contain Only  Alphabet';
    } else {
      return null;
    }
  }
  static String? isValidInputState(String? input) {
    if (input == null || input.isEmpty) {
      return 'Please Type State Name';
    } else if (!RegExp(r'^[a-zA-Zء-ي\s]+$').hasMatch(input)) {
      return 'State Contain Only Alphabet';
    } else {
      return null;
    }
  }

  static bool isValidZip(String? input, [int minLength = 6]) {
    if (input == null || input.isEmpty) {
      return false;
    }
    bool hasMinLength = input.length >= minLength;

    if (!hasMinLength) {
      return false;
    }

    if (hasMinLength) {
      return true;
    }
    return true;
  }

  static String? isValidInputZip(String? input,[int minLength = 6]) {
    bool hasMinLength = input!.length >= minLength;
    if (input.isEmpty) {
      return 'Please Type Zip Code';
    } else if (! RegExp("[0-9]").hasMatch(input)) {
      return 'Zip Code Contain Only Number';
    }
    else if(!hasMinLength) {
      return 'Zip Code Must Be At Least 6 Number.';
    }
    else {
      return null;
    }
  }
  static String? isValidInputPhoneNumber(String? input,[int minLength = 12]) {
    bool hasMinLength = input!.length >= minLength;
    if (input.isEmpty) {
      return 'Please Type Your Number';
    } else if (! RegExp("[0-9]").hasMatch(input)) {
      return 'Phone Contain Only Number';
    }
    else if(!hasMinLength) {
      return ' Phone Must Be At Least 12 Number.';
    }
    else {
      return null;
    }
  }

  static bool isValidPassword(String? password, [int minLength = 8]) {
    if (password == null || password.isEmpty) {
      return false;
    }
    // bool hasUppercase = password.contains(RegExp(r'[A-Z]'));
    // bool hasDigits = password.contains(RegExp(r'[0-9]'));
    // bool hasLowercase = password.contains(RegExp(r'[a-z]'));
    // bool hasSpecialCharacters =
    //     password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
    bool hasMinLength = password.length >= minLength;

    if (!hasMinLength) {
      return false;
    }

    // if (!hasDigits) {
    //   return 'Your password must contain at least 1 digits';
    // }
    //
    // if (!hasUppercase) {
    //   return 'Your password must contain at least 1 Uppercase.';
    // }
    //
    // if (!hasLowercase) {
    //   return 'Your password must contain at least 1 Lowercase.';
    // }
    //
    // if (!hasLowercase) {
    //   return 'Your password must contain at least 1 Lowercase.';
    // }
    //
    // if (!hasSpecialCharacters) {
    //   return 'Your password must contain at least 1 special character.';
    // }

    /*if (hasDigits &
        hasUppercase &
        hasLowercase &
        hasSpecialCharacters &
        hasMinLength) {
      return null;
    }*/

    if (hasMinLength) {
      return true;
    }
    return true;
  }

  static String? isPasswordValid(String? password, [int minLength = 8]) {
    if (password == null || password.isEmpty) {
      return 'Please type your password.';
    }
    bool hasMinLength = password.length >= minLength;

    if (!hasMinLength) {
      return 'Your password must be at least 8 alphanumeric length.';
    }

    if (hasMinLength) {
      return null;
    }
    return null;
  }
  static void showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message),backgroundColor: Colors.red));
  }

  static void showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(message)
    )
    );
  }

  static String getInitials(String name) => name.isNotEmpty
      ? name.trim().split(' ').map((l) => l[0]).take(2).join()
      : '';

}
