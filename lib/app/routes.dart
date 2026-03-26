import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:now_movie/dashboard/dashboard_controller.dart';
import 'package:now_movie/dashboard/dashboard_screen.dart';
import 'package:get/get.dart';
import 'package:now_movie/movie/movie_controller.dart';
import 'package:now_movie/movie/movie_screen.dart';

const dashboard = '/dashboard';
const movieRoute = '/movie';

final routes = [
  GetPage(name: dashboard, page: () => const DashboardScreen(), binding: DashboardBinding()),
  GetPage(
      name: movieRoute,
      page: () => const MovieScreen(),
      customTransition: LandscapeCustomTransition(),
      transitionDuration: const Duration(milliseconds: 350),
      popGesture: false, // Bắt buộc: Tắt hiệu ứng vuốt giật từ cạnh trái của iOS
      binding: MovieBinding(),
      opaque: false),
];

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

class LandscapeCustomTransition extends CustomTransition {
  @override
  Widget buildTransition(
    BuildContext context,
    Curve? curve,
    Alignment? alignment,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final curvedAnimation = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutQuart,
      reverseCurve: Curves.easeInQuart,
    );

    return AnimatedBuilder(
      animation: curvedAnimation,
      builder: (context, childWidget) {
        // Xoay dần về 0 độ (từ góc ngang trả về góc thẳng đứng)
        final rotation = (1 - curvedAnimation.value) * (pi / 2);

        // Thu nhỏ lại một nửa
        final scale = 0.5 + (0.5 * curvedAnimation.value);

        // Mờ dần
        final opacity = curvedAnimation.value;

        return Opacity(
          opacity: opacity,
          child: Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..scale(scale, scale)
              ..rotateZ(rotation),
            child: childWidget,
          ),
        );
      },
      child: child,
    );
  }
}
