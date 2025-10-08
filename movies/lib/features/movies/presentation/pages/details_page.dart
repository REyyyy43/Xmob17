import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/movie.dart';
import '../bloc/movie_bloc.dart';
import '../bloc/movie_state.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final movieId = ModalRoute.of(context)!.settings.arguments as int;

    // Obtenemos el estado actual del bloc
    final state = context.watch<MovieBloc>().state;

    Movie? movie;

    if (state is MovieLoadedState) {
      movie = state.movies.firstWhere(
        (m) => m.id == movieId,
        orElse: () => Movie(
          id: 0,
          title: 'Película no encontrada',
          overview: '',
          posterPath: '',
          backdropPath: '',
          releaseDate: '',
        ),
      );
    }

    if (movie == null || movie.id == 0) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detalles')),
        body: const Center(child: Text('Película no encontrada')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(movie.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network('https://image.tmdb.org/t/p/w500${movie.posterPath}'),
            const SizedBox(height: 8),
            Text(
              movie.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(movie.overview, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            Text(
              'Lanzamiento: ${movie.releaseDate}',
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
