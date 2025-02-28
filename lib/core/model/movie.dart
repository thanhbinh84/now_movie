class Movie {
  final double imdbRating;
  final String classification;
  final String length;
  final String title;
  final List<Genre> genreList;
  final String backdrop;
  final String poster;
  final String description;

  Movie(
      {required this.imdbRating,
      required this.description,
      required this.classification,
      required this.length,
      required this.title,
      required this.backdrop,
      required this.poster,
      required this.genreList});

  static const keyImdbRating = 'imdb_rating';
  static const keyLength = 'length';
  static const keyClassification = 'classification';
  static const keyGenres = 'genres';
  static const keyTitle = 'title';
  static const keyMovies = 'movies';
  static const keyPoster = 'poster';
  static const keyBackdrop = 'backdrop';
  static const keyDescription = 'overview';

  factory Movie.fromJson(Map<String, dynamic> map) {
    return Movie(
        description: map[keyDescription],
        poster: map[keyPoster],
        backdrop: map[keyBackdrop],
        imdbRating: map[keyImdbRating],
        classification: map[keyClassification],
        genreList: (map[keyGenres] as List).map<Genre>((e) => Genre.getGenre(e)).toList(),
        title: map[keyTitle],
        length: map[keyLength]);
  }
}

class Genre {
  final String name;

  const Genre._internal(this.name);

  static const action = Genre._internal('Action');
  static const crime = Genre._internal('Crime');
  static const drama = Genre._internal('Drama');
  static const biography = Genre._internal('Biography');
  static const history = Genre._internal('History');
  static const animation = Genre._internal('Animation');
  static const adventure = Genre._internal('Adventure');
  static const sciFi = Genre._internal('Sci-Fi');
  static const romance = Genre._internal('Romance');
  static const family = Genre._internal('Family');
  static const thriller = Genre._internal('Thriller');
  static const war = Genre._internal('War');
  static const mystery = Genre._internal('Mystery');

  static List<Genre> get list => [
        action,
        crime,
        drama,
        biography,
        history,
        animation,
        adventure,
        sciFi,
        romance,
        family,
        thriller,
        war,
        mystery
      ];

  static Genre getGenre(String name) {
    return list.firstWhere((e) => e.name == name);
  }
}
