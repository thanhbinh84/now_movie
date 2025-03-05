import 'package:get/get.dart';
import 'package:now_movie/app/routes.dart';
import 'package:now_movie/core/controller/base_controller.dart';
import 'package:now_movie/core/model/movie.dart';
import 'package:now_movie/core/repository/movie_repository.dart';

class DashboardController extends BaseController {
  static DashboardController get to => Get.find();
  final movieRepository = Get.find<MovieRepository>();
  final genreMovieMap = Rx<Map<Genre, List<Movie>>>({});
  List<Movie> movieList = [];

  @override
  onInit() {
    super.onInit();
    _getMovieList();
  }

  _getMovieList() async {
    try {
      loading();
      movieList = await movieRepository.getMovieList();
      genreMovieMap.value = _generateSortedGenreMovieMap(movieList);
      genreMovieMap.refresh();
      success();
    } catch (e, s) {
      error(error: e.toString(), stackTrace: s);
    }
  }

  Map<Genre, List<Movie>> _generateSortedGenreMovieMap(List<Movie> movieList) {
    Map<Genre, List<Movie>> genreMovieMap = {};
    for (Movie movie in movieList) {
      for (Genre genre in movie.genreList) {
        var list = genreMovieMap[genre];
        genreMovieMap[genre] = list != null ? [...list, movie] : [movie];
      }
    }
    for (var genre in genreMovieMap.keys) {
      genreMovieMap[genre]
          ?.sort((Movie left, Movie right) => right.imdbRating.compareTo(left.imdbRating));
    }
    return genreMovieMap;
  }

  goToMovieScreen(Movie movie) => Get.toNamed(Routes.movie, arguments: movie);
}
