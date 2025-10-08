import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_popular_movies.dart';

import 'movie_event.dart';
import 'movie_state.dart';

class MovieBloc extends Bloc<MovieEvent, MovieState> {
  final GetPopularMovies getPopularMovies;

  MovieBloc({required this.getPopularMovies}) : super(MovieInitialState()) {
    on<MovieInitEvent>((event, emit) async {
      emit(MovieLoadingState());
      try {
        final movies = await getPopularMovies();
        emit(MovieLoadedState(movies: movies));
      } catch (e) {
        emit(MovieErrorState(e.toString()));
      }
    });

    on<MovieListLoadEvent>((event, emit) async {
      emit(MovieLoadingState(movies: state.movies));
      try {
        final movies = await getPopularMovies();
        emit(MovieLoadedState(movies: movies));
      } catch (e) {
        emit(MovieErrorState(e.toString(), movies: state.movies));
      }
    });

    on<MovieDetailsLoadEvent>((event, emit) async {
      emit(MovieLoadingState(movies: state.movies, selectedMovie: state.selectedMovie));
      // se podría usar otro usecase de detalles
    });
  }
}
