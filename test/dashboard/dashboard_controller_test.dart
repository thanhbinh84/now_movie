import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mockito/mockito.dart';
import 'package:now_movie/core/repository/movie_repository.dart';
import 'package:now_movie/dashboard/dashboard_controller.dart';

import '../helper.dart';
import '../shared_mock.mocks.dart';


void main() {
  group('Group and sorting', () {
    Get.reset();
    final mockMovieRepository = Get.put<MovieRepository>(MockMovieRepository());
    when(mockMovieRepository.getMovieList()).thenAnswer((_) => Future.value(mockMovieList));
    final dashboard = Get.put(DashboardController());
    test('Group movie by Genre', () {
      expect(dashboard.genreMovieMap.value.keys.length, genreList.length);
    });

    test('Within each genre, sort movies by IMDB rating in descending order', () {
      final sortedMovieList = dashboard.genreMovieMap.value[commonGenre];
      expect(sortedMovieList?.first, mockHighestImdbMovie);
      expect(sortedMovieList?.last, mockLowestImdbMovie);
    });
  });
}
