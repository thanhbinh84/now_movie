import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:now_movie/movie/movie_controller.dart';
import 'package:now_movie/movie/movie_screen.dart';

import '../helper.dart';

void main() {
  testWidgets(
      'The screen should display the following details: Genre/Length/IMDB rating/Age classification',
      (tester) async {
    Get.put<MovieController>(ManualMockMovieController());
    await tester.pumpGetApp(MovieScreen());
    expect(find.text(mockLowestImdbMovie.genreList.first.name), findsOneWidget);
    expect(find.text(mockLowestImdbMovie.length), findsOneWidget);
    expect(find.text(mockLowestImdbMovie.imdbRating.toString()), findsOneWidget);
    expect(find.text(mockLowestImdbMovie.classification), findsOneWidget);
  });
}
