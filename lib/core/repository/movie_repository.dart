import 'package:now_movie/core/api/MovieApi.dart';
import 'package:now_movie/core/model/movie.dart';
import 'package:get/get.dart';

class MovieRepository {
  final movieApi = Get.find<MovieApi>();

  Future<List<Movie>> getMovieList() => movieApi.getMovieList();
}
