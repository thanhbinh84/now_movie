import 'package:get/get.dart';
import 'package:now_movie/core/controller/base_controller.dart';
import 'package:now_movie/core/model/movie.dart';

class MovieController extends BaseController {
  static MovieController get to => Get.find();
  final movie = Movie().obs;

  @override
  onInit() {
    super.onInit();
    movie.value = Get.arguments;
    movie.refresh();
  }

  simulateLoading() async {
    print('simulateLoading');
    loading();
    await Future.delayed(Duration(seconds: 3));
    success();
  }
}
