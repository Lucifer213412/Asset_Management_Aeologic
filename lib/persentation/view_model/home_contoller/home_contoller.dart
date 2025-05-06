import 'package:assest_managment/domain/model/home/chart_model.dart';
import 'package:assest_managment/persentation/view_model/base_controller/base_controller.dart';
import 'package:get/get.dart';

class HomeController extends BaseController {
  var chartData = <ChartData>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    fetchChartData();
    super.onInit();
  }

  void fetchChartData() async {
    await Future.delayed(const Duration(seconds: 1)); // Simulating API delay

    // Mock API response
    var response = [
      ChartData(category: 'Organization', quantity: 10),
      ChartData(category: 'Branch', quantity: 20),
      ChartData(category: 'Department', quantity: 30),
      ChartData(category: 'User', quantity: 65),
      ChartData(category: 'Asset', quantity: 90),

    ];

    chartData.assignAll(response);
    isLoading.value = false;
  }
}
