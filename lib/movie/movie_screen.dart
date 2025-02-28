import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:now_movie/core/model/movie.dart';
import 'package:now_movie/core/util/sizes.dart';
import 'package:now_movie/core/widget/base_screen.dart';
import 'package:now_movie/dashboard/dashboard_controller.dart';

class MovieScreen extends StatelessWidget {
  const MovieScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final movie = Get.arguments;
    return BaseScreen(MovieView(movie));
  }
}

class MovieView extends GetView<DashboardController> {
  final Movie movie;

  const MovieView(this.movie, {super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          CachedNetworkImage(
            fit: BoxFit.fitWidth,
            width: MediaQuery.of(context).size.width,
            imageUrl: movie.backdrop,
            progressIndicatorBuilder: (context, url, downloadProgress) =>
                CircularProgressIndicator(value: downloadProgress.progress),
            errorWidget: (context, url, error) => Icon(Icons.error),
          ),
          DetailsView(movie)
        ],
      ),
    );
  }
}

class DetailsView extends StatelessWidget {
  final Movie movie;

  const DetailsView(this.movie, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(paddingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(movie.title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
          SizedBox(height: paddingL),
          Row(children: movie.genreList.map((genre) => TextBox(genre.name)).toList()),
          SizedBox(height: paddingM),
          Row(
            children: [
              TextBox(movie.length),
              TextBox(movie.imdbRating.toString()),
              TextBox(movie.classification)
            ],
          ),
          SizedBox(height: paddingL),
          Text(movie.description,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white))
        ],
      ),
    );
  }
}

class TextBox extends StatelessWidget {
  final String text;

  const TextBox(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(paddingXS),
      margin: EdgeInsets.only(right: paddingXS),
      decoration:
          BoxDecoration(color: Color.fromRGBO(65, 65, 65, 1), borderRadius: BorderRadius.all(Radius.circular(5))),
      child: Text(
        text,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Color.fromRGBO(198, 198, 198, 1)),
      ),
    );
  }
}
