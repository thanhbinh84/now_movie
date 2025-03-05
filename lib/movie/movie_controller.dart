import 'package:get/get.dart';
import 'package:now_movie/core/controller/base_controller.dart';
import 'package:now_movie/core/model/movie.dart';

class MovieController extends BaseController {
  final movie = Movie().obs;

  @override
  onInit() {
    super.onInit();
    movie.value = Get.arguments;
    movie.refresh();
  }
}
