import 'package:now_movie/core/model/movie.dart';

abstract class MovieApi {
  Future<List<Movie>> getMovieList();
}