import 'package:get_it/get_it.dart';
import 'core/network/dio_client.dart';
import 'features/movies/data/datasources/movie_remote_data_source.dart';
import 'features/movies/domain/usecases/get_popular_movies.dart';
import 'features/movies/presentation/bloc/movie_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Core
  sl.registerLazySingleton(() => DioClient());

  // Data sources
  sl.registerLazySingleton(() => MovieRemoteDataSource(sl()));

  // Use cases
  sl.registerLazySingleton(() => GetPopularMovies(sl()));

  // Bloc
  sl.registerFactory(() => MovieBloc(getPopularMovies: sl()));
}
