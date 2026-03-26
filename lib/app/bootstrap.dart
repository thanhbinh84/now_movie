import 'dart:async';

import 'package:flutter/services.dart';
import 'package:now_movie/app/app.dart';
import 'package:now_movie/core/api/LocalStorageMovieApi.dart';
import 'package:now_movie/core/api/MovieApi.dart';
import 'package:now_movie/core/repository/movie_repository.dart';
import 'package:now_movie/core/service/file_service.dart';
import 'package:now_movie/core/util/error_handler.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void bootstrap() async {
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();
    await _initAppServices();
    _forcePortraitMode();
    // runApp(const App());
    runApp(MaterialApp(home: Page1()));
  }, (e, s) => ErrorHandler.handleError(e, s: s));
}

_initAppServices() async {
  Get.put(FileService(), permanent: true);
  Get.put<MovieApi>(LocalStorageMovieApi(), permanent: true);
  Get.put(MovieRepository(), permanent: true);
}

Future<void> _forcePortraitMode() async {
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
}
