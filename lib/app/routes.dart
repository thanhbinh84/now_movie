import 'package:now_movie/dashboard/dashboard_controller.dart';
import 'package:now_movie/dashboard/dashboard_screen.dart';
import 'package:get/get.dart';
import 'package:now_movie/movie/movie_controller.dart';
import 'package:now_movie/movie/movie_screen.dart';

class Routes {
  static const dashboard = '/dashboard';
  static const movie = '/movie';

  static final routes = [
    GetPage(name: dashboard, page: () => const DashboardScreen(), binding: DashboardBinding()),
    GetPage(
        name: movie,
        page: () => const MovieScreen(),
        transition: Transition.zoom,
        transitionDuration: Duration(seconds: 5),
        binding: MovieBinding(),
        opaque: false),
  ];
}

class DashboardBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(DashboardController());
  }
}

class MovieBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(MovieController());
  }
}
