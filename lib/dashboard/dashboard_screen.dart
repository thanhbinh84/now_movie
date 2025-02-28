import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:now_movie/core/model/movie.dart';
import 'package:now_movie/core/widget/base_screen.dart';
import 'package:now_movie/dashboard/dashboard_controller.dart';

class DashboardScreen extends GetView<DashboardController> {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseScreen(title: 'Now Movies', controller: controller, GenreListView());
  }
}

class GenreListView extends GetView<DashboardController> {
  const GenreListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final genreMovieMap = controller.genreMovieMap.value;
      return _listView(context, genreMovieMap);
    });
  }

  _listView(context, Map<Genre, List<Movie>> map) {
    final genres = map.keys.toList();
    return ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: genres.length,
        itemBuilder: (BuildContext context, int index) {
          return Row(children: [
            Text('${genres[index].name}: ${map[genres[index]]?.length}',
                style: Theme.of(context).textTheme.headlineMedium),
          ]);
        });
  }
}
