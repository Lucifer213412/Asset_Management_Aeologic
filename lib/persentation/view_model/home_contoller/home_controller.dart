import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/app_logger.dart';
import 'package:assest_managment/data/service/dashboard_service.dart';
import 'package:assest_managment/domain/model/dashboard/dashboard_model.dart';
import 'package:assest_managment/domain/model/home/chart_model.dart';
import 'package:assest_managment/persentation/view/widget/snack_bar/snack_bar/show_snack_bar.dart';
import 'package:assest_managment/persentation/view_model/base_controller/base_controller.dart';
import 'package:get/get.dart';

class HomeController extends BaseController {
  final DashboardService dashboardService = DashboardService();
  var chartData = <ChartData>[].obs;
  var dashboardData =Rxn<DashboardData>();

  var isGridLoaded = false.obs;
  var isChartLoaded = false.obs;

  final filterMap = {
    '7 Days': '7days',
    '4 Weeks': '4weeks',
    '6 Months': '6months',
    '12 Months': '12months',
  };

  var selectedFilterKey = '7 Days'.obs; // shown in dropdown
  var selectedFilter = '7days'.obs;     // sent to API

  //var isLoading = true.obs;

  @override
  void onInit() {
    getDashboard();
    super.onInit();
  }

  Future<void> getDashboard() async {
    //showLoader();
    isGridLoaded.value = false;
    isChartLoaded.value = false;
    try {
      // Fetch user list from the service
      //final DashboardResponse dashboardResponse = await dashboardService.getDashboard(period: selectedFilter.value,);

      final String period = filterMap[selectedFilter.value] ?? '7days';

      final DashboardResponse dashboardResponse =
      await dashboardService.getDashboard(period: period);
      // Update observable list
      dashboardData.value = dashboardResponse.data;
      isGridLoaded.value = true; // ✅ Grid ready
      await Future.delayed(const Duration(milliseconds: 300));

        var response = [
          ChartData(category: 'Organization', quantity: dashboardResponse.data?.counts?.organizations ?? 0 ),
          ChartData(category: 'Branch', quantity: dashboardResponse.data?.counts?.branches ?? 0),
          ChartData(category: 'Department', quantity: dashboardResponse.data?.counts?.departments ?? 0),
          ChartData(category: 'User', quantity: dashboardResponse.data?.counts?.users ?? 0),
          ChartData(category: 'Asset', quantity: dashboardResponse.data?.counts?.assets ?? 0),

        ];

        chartData.assignAll(response);
      isChartLoaded.value = true;

      AppLogger.log("Fetched ${dashboardData} users successfully.");
    } catch (e) {
      AppLogger.logError("Error fetching users: $e");
      showErrorSnackBar(message: AppString.defaultErrorMessage);
    } finally {
      hideLoader();
    }
  }

  void updateFilter(String newKey) {
    selectedFilterKey.value = newKey;
    selectedFilter.value = filterMap[newKey]!;
    getDashboard();
  }


// void updateFilter(String newFilter) {
  //   selectedFilter.value = newFilter;
  //   getDashboard(); // refresh data with new filter
  // }
  // void fetchChartData() async {
  //   showLoader();
  //   await Future.delayed(const Duration(seconds: 1)); // Simulating API delay
  //
  //   // Mock API response
  //   var response = [
  //     ChartData(category: 'Organization', quantity: 10),
  //     ChartData(category: 'Branch', quantity: 20),
  //     ChartData(category: 'Department', quantity: 30),
  //     ChartData(category: 'User', quantity: 65),
  //     ChartData(category: 'Asset', quantity: 90),
  //
  //   ];
  //
  //   chartData.assignAll(response);
  //   hideLoader();
  // }
}
