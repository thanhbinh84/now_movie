import 'package:get/get.dart';
import 'package:now_movie/core/api/MovieApi.dart';
import 'package:now_movie/core/model/movie.dart';
import 'package:now_movie/core/service/file_service.dart';
import 'package:now_movie/core/util/utils.dart';

class LocalStorageMovieApi extends GetxService implements MovieApi {
  static const keyMovieListJson = 'keyMovieListJson';
  List<Movie> movieList = [];

  @override
  Future<List<Movie>> getMovieList() async {
    if (movieList.isEmpty) {
      final fileService = Get.find<FileService>();
      Map<String, dynamic> map = await Utils.parseJsonFromAssets(fileService.movieFilePath);
      movieList = (map[Movie.keyMovies] as List).map<Movie>((e) => Movie.fromJson(e)).toList();
    }
    return movieList;
  }
}
