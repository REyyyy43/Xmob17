import '../../domain/entities/movie.dart';
import '../../domain/repositories/movie_repository.dart';
import '../datasources/movie_remote_data_source.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieRemoteDataSource remoteDataSource;

  MovieRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Movie>> getPopularMovies() async {
    try {
      return await remoteDataSource.getPopularMovies();
    } catch (e) {
      throw Exception('Error al obtener películas populares: $e');
    }
  }

  @override
  Future<Movie> getMovieDetails(int movieId) async {
    try {
      return await remoteDataSource.getMovieDetails(movieId);
    } catch (e) {
      throw Exception('Error al obtener detalles de película: $e');
    }
  }
}
