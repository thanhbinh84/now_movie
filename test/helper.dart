import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mockito/mockito.dart';
import 'package:now_movie/app/routes.dart';
import 'package:now_movie/core/model/movie.dart';
import 'package:now_movie/core/repository/movie_repository.dart';
import 'package:now_movie/core/service/file_service.dart';
import 'package:now_movie/dashboard/dashboard_controller.dart';
import 'package:now_movie/movie/movie_controller.dart';

class ManualMockFileService with Mock implements FileService {
  @override
  String get movieFilePath => 'assets/test/movies_test.json';
}

class ManualMockMovieController extends GetxController with Mock implements MovieController {
  @override
  RxStatus get status => RxStatus.success();

  @override
  Rx<Movie> get movie => mockLowestImdbMovie.obs;
}

class ManualMockDashboardController extends GetxController
    with Mock
    implements DashboardController {
  @override
  RxStatus get status => RxStatus.success();

  @override
  Rx<Map<Genre, List<Movie>>> get genreMovieMap => Rx<Map<Genre, List<Movie>>>({});
}

class ManualMockMovieRepository with Mock implements MovieRepository {
  @override
  Future<List<Movie>> getMovieList() {
    return Future.value([]);
  }
}

extension PumpGetApp on WidgetTester {
  Future<void> pumpGetApp(Widget widget) async {
    await _setSurfaceSize(binding);
    return pumpWidget(GetMaterialApp(home: widget));
  }

  Future<void> pumpGetAppWithRoute(Widget widget) async {
    await _setSurfaceSize(binding);
    return pumpWidget(GetMaterialApp(
      getPages: Routes.routes,
      home: widget,
    ));
  }
}

_setSurfaceSize(binding) async => await binding.setSurfaceSize(Size(360, 780));

void initAppServices() {
  Get.put<MovieRepository>(ManualMockMovieRepository());
  Get.put<DashboardController>(ManualMockDashboardController());
}

final genreList = [Genre.adventure, Genre.action, Genre.thriller];
final commonGenre = genreList[0];

final mockLowestImdbMovie = Movie(
  imdbRating: 6,
  length: '1h30',
  classification: '16+',
  title: 'movie with low imdb',
  genreList: [commonGenre],
);
final mockHighestImdbMovie = Movie(
  imdbRating: 9,
  title: 'movie with high imdb',
  genreList: [commonGenre, genreList[1]],
);
final mockMediumImdbMovie = Movie(
  imdbRating: 7,
  title: 'movie with medium imdb',
  genreList: [commonGenre],
);

final mockSingleMovie = Movie(imdbRating: 6, title: 'single movie', genreList: [genreList[2]]);

final mockMovieList = [mockLowestImdbMovie, mockHighestImdbMovie, mockSingleMovie];
