import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:now_movie/core/controller/base_controller.dart';
import 'package:now_movie/core/model/movie.dart';

class MovieController extends BaseController {
  static MovieController get to => Get.find();
  final movie = Movie().obs;

  // Prevent multiple taps during the delay sequence
  bool _isClosing = false;

  @override
  onInit() {
    super.onInit();
    _forceLandscapeMode();
    movie.value = Get.arguments;
    movie.refresh();
  }

  @override
  onClose() {
    super.onClose();
  }

  simulateLoading() async {
    print('simulateLoading');
    loading();
    await Future.delayed(const Duration(seconds: 3));
    success();
  }

  void _forceLandscapeMode() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeRight,
      DeviceOrientation.landscapeLeft,
    ]);
  }

  // Sequential execution: Force OS rotation -> Wait -> Flutter transit
  Future<void> closeScreen() async {
    if (_isClosing) return;
    _isClosing = true;

    // 1. Force OS level rotation back to portrait
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    // 2. Wait for OS window rotation to completely finish (approx 450ms)
    await Future.delayed(const Duration(milliseconds: 450));

    // 3. Trigger custom transition
    Get.back();
  }
}
