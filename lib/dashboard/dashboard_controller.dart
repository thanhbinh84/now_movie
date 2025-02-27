import 'package:get/get.dart';
import 'package:now_movie/app/routes.dart';
import 'package:now_movie/core/controller/base_controller.dart';
import 'package:now_movie/core/model/movie.dart';
import 'package:now_movie/core/repository/movie_repository.dart';

class DashboardController extends BaseController {
  final movieRepository = Get.find<MovieRepository>();
  final genreMovieList = Rx<List<GenreMovie>>([]);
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
      genreMovieList.value = _generateGenreMovieList(movieList);
      genreMovieList.refresh();
      success();
    } catch (e, s) {
      error(error: e.toString(), stackTrace: s);
    }
  }

  List<GenreMovie> _generateGenreMovieList(List<Movie> movieList) {
    List<GenreMovie> genreMovieList = [];
    for (Movie movie in movieList) {
      for (Genre genre in movie.genreList) {
        genreMovieList.add(GenreMovie(movie: movie, genre: genre));
      }
    }
    return genreMovieList;
  }

  goToMovieScreen() => Get.toNamed(Routes.movie);
}
