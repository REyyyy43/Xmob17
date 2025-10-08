import '../../domain/entities/movie.dart';

abstract class MovieState {
  final List<Movie> movies;
  final Movie? selectedMovie;

  MovieState({this.movies = const [], this.selectedMovie});
}

class MovieInitialState extends MovieState {
  MovieInitialState() : super();
}

class MovieLoadingState extends MovieState {
  MovieLoadingState({List<Movie> movies = const [], Movie? selectedMovie})
      : super(movies: movies, selectedMovie: selectedMovie);
}

class MovieLoadedState extends MovieState {
  MovieLoadedState({List<Movie> movies = const [], Movie? selectedMovie})
      : super(movies: movies, selectedMovie: selectedMovie);
}

class MovieErrorState extends MovieState {
  final String message;
  MovieErrorState(this.message, {List<Movie> movies = const [], Movie? selectedMovie})
      : super(movies: movies, selectedMovie: selectedMovie);
}
