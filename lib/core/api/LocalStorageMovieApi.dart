import 'package:get/get.dart';
import 'package:now_movie/core/api/MovieApi.dart';
import 'package:now_movie/core/model/movie.dart';
import 'package:now_movie/core/util/utils.dart';

class LocalStorageMovieApi extends GetxService implements MovieApi {
  static const keyMovieListJson = 'keyMovieListJson';
  List<Movie> movieList = [];

  @override
  Future<List<Movie>> getMovieList() async {
    if (movieList.isEmpty) {
      Map<String, dynamic> map = await Utils.parseJsonFromAssets('assets/movies.json');
      movieList = (map[Movie.keyMovies] as List).map<Movie>((e) => Movie.fromJson(e)).toList();
    }
    return movieList;
  }
}
