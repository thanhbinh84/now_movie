import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:grouped_list/grouped_list.dart';
import 'package:now_movie/core/model/movie.dart';
import 'package:now_movie/core/widget/base_screen.dart';
import 'package:now_movie/dashboard/dashboard_controller.dart';

class DashboardScreen extends GetView<DashboardController> {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseScreen(title: 'Now Movies', controller: controller, MovieListView());
  }
}

class MovieListView extends GetView<DashboardController> {
  const MovieListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final genreMovieList = controller.genreMovieList.value;
      return _groupedListView(context, genreMovieList);
    });
  }

  _groupedListView(context, List<GenreMovie> genreMovieList) {
    return GroupedListView<GenreMovie, Genre>(
      elements: genreMovieList,
      groupBy: (genreMovie) {
        return genreMovie.genre;
      },
      itemComparator: (GenreMovie left, GenreMovie right) =>
          left.movie.imdbRating.compareTo(right.movie.imdbRating),
      groupSeparatorBuilder: (Genre genre) => Padding(
        padding: const EdgeInsets.only(left: 15, bottom: 8, top: 25),
        child: Text(
          genre.name,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      indexedItemBuilder: (context, genreMovie, index) {
        return Card(
          elevation: 8.0,
          margin: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
          child: SizedBox(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 5.0),
              title: Text(genreMovie.movie.title),
              trailing: Text('${index + 1}', style: Theme.of(context).textTheme.bodyLarge),
            ),
          ),
        );
      },
    );
  }
}
