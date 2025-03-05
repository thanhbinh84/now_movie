import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mockito/mockito.dart';
import 'package:now_movie/core/api/LocalStorageMovieApi.dart';
import 'package:now_movie/core/api/MovieApi.dart';
import 'package:now_movie/core/repository/movie_repository.dart';
import 'package:now_movie/core/service/file_service.dart';

import '../../helper.dart';
import '../../shared_mock.mocks.dart';

void main() {
  test('Repository should load movie list properly', () async {
    Get.reset();
    final api = Get.put<MovieApi>(MockMovieApi());
    final repository = Get.put(MovieRepository());
    when(api.getMovieList()).thenAnswer((_) => Future.value(mockMovieList));
    final movieList = await repository.getMovieList();
    expect(movieList.length, mockMovieList.length);
  });
}