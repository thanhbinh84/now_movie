import 'package:now_movie/dashboard/dashboard_controller.dart';
import 'package:now_movie/dashboard/dashboard_screen.dart';
import 'package:get/get.dart';

class Routes {
  static const dashboard = '/dashboard';
  static const movie = '/movie';

  static final routes = [
    GetPage(name: dashboard, page: () => const DashboardScreen(), binding: DashboardBinding()),
  ];
}

class DashboardBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(DashboardController());
  }
}
