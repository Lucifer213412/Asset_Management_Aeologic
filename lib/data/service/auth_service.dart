import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/core/utils/data_state.dart';
import 'package:assest_managment/data/repositories/app_repositery.dart';
import 'package:assest_managment/domain/model/auth/log_in_response_model.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
import 'package:flutter/foundation.dart';

// class LoginService {
//   AppRepository appRepository = AppRepository();
//
//
//   static bool login(String email, String password) {
//     return email == "test@gmail.com" && password == "123456";
//   }
//
//   Future<LoginResponse> loginUser(
//       String userEmailId, String userPassword) async {
//     try {
//       AppRepository appRepository = AppRepository();
//       DataState<LoginResponse> value =
//       await appRepository.loginUser(userEmailId, userPassword);
//       if (kDebugMode) {
//         print("value : ${value.toString()}");
//       }
//       if (value is DataSuccess) {
//         if (value.data != null) {
//           LoginResponse loginResponse = value.data!;
//        //   AppLogger.log("DATA : ${loginResponse.message.toString()}");
//           return loginResponse;
//         }
//     else {
//           LoginResponse loginResponse = value.data!;
//           AppLogger.log("Empty or error response");
//           return loginResponse;
//         }
//       }
//
//       if (value is DataFailed) {
//         AppLogger.log("API request failed: ${value.data}");
//         return value.data!;
//       }
//     } on Exception catch (error) {
//       AppLogger.logError("An unexpected error occurred: $error");
//     }
//
//     return LoginResponse.fromJson({});
//   }
// }
class AuthService {
  final AppRepository appRepository = AppRepository();

  Future<LoginResponse?> loginUser(String userEmailId, String userPassword) async {
    try {
      final DataState<LoginResponse> result = await appRepository.loginUser(userEmailId, userPassword);

      if (result is DataSuccess && result.data != null) {
        AppLogger.log("Login successful.");
        return result.data!;
      } else if (result is DataFailed) {
        AppLogger.logError("Login failed: ${result.error ?? 'Unknown error'}");

        // Show user-facing error based on known error types
        // showErrorSnackBar(
        //   message: result.error ?? AppString.defaultErrorMessage,
        // );
        return LoginResponse();
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in login: $e");
      showErrorSnackBar(message: e.toString());
      return null;
    }
    return LoginResponse();
  }
}
