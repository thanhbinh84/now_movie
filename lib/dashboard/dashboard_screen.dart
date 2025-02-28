import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:now_movie/core/model/movie.dart';
import 'package:now_movie/core/util/sizes.dart';
import 'package:now_movie/core/widget/base_screen.dart';
import 'package:now_movie/dashboard/dashboard_controller.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseScreen(title: 'Now Movies', GenreListView());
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
        padding: const EdgeInsets.only(left: 10),
        itemCount: genres.length,
        itemBuilder: (BuildContext context, int index) {
          final genre = genres[index];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: paddingL, bottom: paddingM),
                child: Text(
                  genre.name,
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 25),
                ),
              ),
              MovieListView(map[genre] ?? []),
            ],
          );
        });
  }
}

class MovieListView extends StatelessWidget {
  final List<Movie> movieList;

  const MovieListView(this.movieList, {super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: Sizes.movieItemListHeight,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: movieList.length,
          itemBuilder: (BuildContext context, int index) {
            return MovieItem(movieList[index], index);
          }, ),
    );
  }
}

class MovieItem extends GetView<DashboardController> {
  final Movie movie;
  final int index;

  const MovieItem(this.movie, this.index, {super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => controller.goToMovieScreen(movie),
      child: Padding(
          padding: const EdgeInsets.only(right: paddingM),
          child: Stack(children: [
            Padding(
              padding: const EdgeInsets.only(left: paddingS),
              child: CachedNetworkImage(
                width: Sizes.movieItemListWidth,
                height: Sizes.movieItemListHeight,
                imageUrl: movie.poster,
                progressIndicatorBuilder: (context, url, downloadProgress) =>
                    CircularProgressIndicator(value: downloadProgress.progress),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
            ),
            Positioned.fill(
                child: Container(
                    alignment: Alignment.bottomLeft,
                    padding: EdgeInsets.only(bottom: paddingS),
                    child: BorderText('${index + 1}')))
          ])),
    );
  }
}

const fontWeight = FontWeight.w900;
const fontSize = 60.0;

class BorderText extends StatelessWidget {
  final String text;

  const BorderText(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        // Stroked text as border.
        Text(
          text,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: fontWeight,
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 3
              ..color = Colors.white,
          ),
        ),
        // Solid text as fill.
        Text(
          text,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: fontWeight,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}
