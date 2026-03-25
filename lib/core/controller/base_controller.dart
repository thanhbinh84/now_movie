import 'package:get/get.dart';
import 'package:now_movie/core/util/error_handler.dart';

import '../model/movie.dart';

class BaseController extends SuperController {
  @override
  void onInit() {
    super.onInit();
    success();
  }

  loading() {
    change(null, status: RxStatus.loading());
  }

  success() {
    change(null, status: RxStatus.success());
  }

  error({String? error, StackTrace? stackTrace}) {
    if (error != null) {
      ErrorHandler.handleError(error, s: stackTrace);
    }
    change(null, status: RxStatus.error());
  }

  @override
  void onDetached() {}

  @override
  void onHidden() {}

  @override
  void onInactive() {}

  @override
  void onPaused() {}

  @override
  void onResumed() {}
}
