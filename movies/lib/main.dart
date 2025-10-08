import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';

// Importa tus clases de dominio y BLoC
import 'features/movies/data/datasources/movie_remote_data_source.dart';
import 'features/movies/data/repositories/movie_repository_impl.dart';
import 'features/movies/domain/usecases/get_popular_movies.dart';
import 'features/movies/presentation/bloc/movie_bloc.dart';
import 'features/movies/presentation/bloc/movie_event.dart';
import 'features/movies/presentation/pages/movies_page.dart';
import 'features/movies/presentation/pages/details_page.dart';
import 'features/movies/domain/entities/movie.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Instancia de Dio para API
    final dio = Dio();

    // Datasource y Repository
    final remoteDataSource = MovieRemoteDataSource(dio);
    final repository = MovieRepositoryImpl(remoteDataSource: remoteDataSource);

    // Caso de uso
    final getPopularMovies = GetPopularMovies(repository);

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              MovieBloc(getPopularMovies: getPopularMovies)
                ..add(MovieListLoadEvent()), // Cargar películas al inicio
        ),
      ],
      child: MaterialApp(
        title: 'Movies App',
        theme: ThemeData.dark(),
        initialRoute: '/',
        routes: {
          '/': (context) => const MoviesPage(),
          '/details': (context) => const DetailsPage()
        },
      ),
    );
  }
}
