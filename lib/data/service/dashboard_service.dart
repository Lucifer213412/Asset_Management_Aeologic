import 'package:assest_managment/core/utils/data_state.dart';
import 'package:assest_managment/data/repositories/app_repositery.dart';
import 'package:assest_managment/domain/model/dashboard/dashboard_model.dart';
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
class DashboardService{
  final AppRepository appRepository = AppRepository();

  Future<DashboardResponse> getDashboard({String period = '7days'}) async {
    try {
      final DataState<DashboardResponse> result = await appRepository.getDashboard(period: period);
      if (result.data?.status == 200) {
        return result.data!;
      } else if (result is DataFailed) {
        showErrorSnackBar(message: result.error ?? AppString.defaultErrorMessage);
        return DashboardResponse();
      }
    } catch (e) {
      showErrorSnackBar(message: AppString.defaultErrorMessage);
      return DashboardResponse(message: AppString.defaultErrorMessage);
    }
    return DashboardResponse();
  }


// Future<DashboardResponse> getDashboard() async {
  //     try {
  //       final DataState<DashboardResponse> result = await appRepository.getDashboard();
  //
  //       if ( result.data?.status == 200) {
  //         AppLogger.log("getDepartmentList successful.");
  //         return result.data!;
  //       } else if (result is DataFailed) {
  //         AppLogger.logError("getDepartmentList failed: ${result.error ?? 'Unknown error'}");
  //
  //         showErrorSnackBar(
  //           message: result.error ?? AppString.defaultErrorMessage,
  //         );
  //         return DashboardResponse();
  //       }
  //     } catch (e) {
  //       AppLogger.logError("Unexpected error in getDepartmentList: $e");
  //       showErrorSnackBar(message: AppString.defaultErrorMessage);
  //       return DashboardResponse(message:AppString.defaultErrorMessage,);
  //     }
  //
  //     // 🔧 This ensures the function always returns a List<UserListModel>
  //     return DashboardResponse();
  //   }
}