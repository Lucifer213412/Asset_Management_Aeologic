import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/core/utils/data_state.dart';
import 'package:assest_managment/data/repositories/app_repositery.dart';
import 'package:assest_managment/domain/model/auth/log_in_response_model.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';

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
        return LoginResponse(message: result.error);
      }
    } catch (e) {
      AppLogger.logError("Unexpected error in login: $e");
      showErrorSnackBar(message: e.toString());
      return null;
    }
    return LoginResponse();
  }
}
