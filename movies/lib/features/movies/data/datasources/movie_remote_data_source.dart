import 'package:dio/dio.dart';
import '../../domain/entities/movie.dart';

class MovieRemoteDataSource {
  final Dio dio;

  MovieRemoteDataSource(this.dio);

  final String baseUrl = 'https://api.themoviedb.org/3';
  final String apiKey = 'd44c0a4f4f0953fc328bc60561a4610b'; // <- reemplázala con tu key real

  Future<List<Movie>> getPopularMovies() async {
    try {
      final response = await dio.get(
        '$baseUrl/movie/popular',
        queryParameters: {'api_key': apiKey, 'language': 'es-ES', 'page': 1},
      );

      final List results = response.data['results'];
      return results.map((json) => Movie.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Error al cargar películas populares: $e');
    }
  }

  Future<Movie> getMovieDetails(int movieId) async {
    try {
      final response = await dio.get(
        '$baseUrl/movie/$movieId',
        queryParameters: {'api_key': apiKey, 'language': 'es-ES'},
      );

      return Movie.fromJson(response.data);
    } catch (e) {
      throw Exception('Error al cargar detalles de película: $e');
    }
  }
}
