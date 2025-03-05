import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mockito/mockito.dart';
import 'package:now_movie/core/repository/movie_repository.dart';
import 'package:now_movie/dashboard/dashboard_controller.dart';
import 'package:now_movie/dashboard/dashboard_screen.dart';
import 'package:now_movie/movie/movie_screen.dart';

import '../helper.dart';
import '../shared_mock.mocks.dart';

void main() {
  testWidgets('Movies should be grouped by genre', (tester) async {
    Get.reset();
    final mockMovieRepository = Get.put<MovieRepository>(MockMovieRepository());
    when(mockMovieRepository.getMovieList()).thenAnswer((_) => Future.value(mockMovieList));
    Get.put(DashboardController());
    await tester.pumpGetApp(DashboardScreen());
    // After grouping by genre, each genre should be presented one time.
    mockLowestImdbMovie.genreList.map((genre) => expect(find.text(genre.name), findsOneWidget));
    mockHighestImdbMovie.genreList.map((genre) => expect(find.text(genre.name), findsOneWidget));
    mockSingleMovie.genreList.map((genre) => expect(find.text(genre.name), findsOneWidget));
  });

  testWidgets('The movie should enlarge on click', (tester) async {
    Get.reset();
    final mockMovieRepository = Get.put<MovieRepository>(MockMovieRepository());
    when(mockMovieRepository.getMovieList()).thenAnswer((_) => Future.value([mockLowestImdbMovie]));
    Get.put(DashboardController());
    await tester.pumpGetAppWithRoute(DashboardScreen());
    await tester.tap(find.byType(MovieItem));
    await tester.pumpAndSettle();
    expect(find.byType(MovieItem), findsNothing);
    expect(find.byType(MovieScreen), findsOneWidget);
  });

  testWidgets('Error should throw when cannot get movie list', (tester) async {
    Get.reset();
    final mockTrxRepository = Get.put<MovieRepository>(MockMovieRepository());
    when(mockTrxRepository.getMovieList()).thenThrow(Exception(''));
    final controller = Get.put(DashboardController());
    await tester.pumpGetApp(DashboardScreen());
    expect(controller.status.isError, true);
  });
}
