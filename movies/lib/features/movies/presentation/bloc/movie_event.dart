abstract class MovieEvent {}

class MovieInitEvent extends MovieEvent {}

class MovieListLoadEvent extends MovieEvent {}

class MovieDetailsLoadEvent extends MovieEvent {
  final int movieId;
  MovieDetailsLoadEvent(this.movieId);
}
