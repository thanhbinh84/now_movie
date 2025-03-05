import 'package:mockito/annotations.dart';
import 'package:now_movie/core/api/MovieApi.dart';
import 'package:now_movie/core/repository/movie_repository.dart';

@GenerateNiceMocks([MockSpec<MovieRepository>(), MockSpec<MovieApi>()])
class SharedMock {}
