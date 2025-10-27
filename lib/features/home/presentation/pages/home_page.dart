import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_booking/core/di/injections.dart';
import 'package:movie_booking/features/home/presentation/bloc/home_bloc.dart';
import 'package:movie_booking/features/home/presentation/bloc/home_event.dart';
import 'package:movie_booking/features/home/presentation/bloc/home_state.dart';
import 'package:movie_booking/features/home/data/model/home_model.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:dual_screen/dual_screen.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final hinge = MediaQuery.of(context).hinge;
    final screenWidth = MediaQuery.of(context).size.width;

    return BlocProvider(
      create: (context) => getIt<HomeBloc>()..add(const MovieDetailsEvent()),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.deepPurple,
          centerTitle: true,
          title: hinge != null && hinge.bounds.width < hinge.bounds.height
              ? Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.15,
                    ),
                    child: const Text('Movie Booking'),
                  ),
                )
              : const Text('Movie Booking'),
        ),
        body: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            switch (state.status) {
              case HomeStatus.loading:
                return const Center(child: CircularProgressIndicator());

              case HomeStatus.failure:
                return Center(
                  child: Text(
                    state.errorMessage ?? 'Failed to load movies.',
                    style: const TextStyle(color: Colors.red),
                  ),
                );

              case HomeStatus.success:
                final movies = state.data ?? [];

                if (movies.isEmpty) {
                  return const Center(child: Text('No movies found.'));
                }

                return LayoutBuilder(
                  builder: (context, constraints) {
                    int crossAxisCount = 1;

                    if (hinge != null) {
                      // Foldable device layout
                      if (hinge.bounds.width > hinge.bounds.height) {
                        crossAxisCount = 2; // horizontal hinge
                      } else {
                        crossAxisCount = 1; // vertical hinge
                      }

                      return TwoPane(
                        startPane: buildGridView(movies, crossAxisCount),
                        endPane: const SizedBox.shrink(),
                        panePriority: TwoPanePriority.start,
                        paneProportion: 0.5,
                      );
                    } else {
                      // Normal phone layout
                      crossAxisCount = constraints.maxWidth > 600 ? 2 : 1;
                      return buildGridView(movies, crossAxisCount);
                    }
                  },
                );

              default:
                return const SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }

  Widget buildGridView(List<HomeModel> movies, int crossAxisCount) {
    return GridView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: movies.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 2.5,
      ),
      itemBuilder: (context, index) => buildMovieCard(context, movies[index]),
    );
  }

  Widget buildMovieCard(BuildContext context, HomeModel movie) {
    final title = movie.title ?? 'Unknown Title';
    final popularity = movie.popularity?.toString() ?? 'N/A';
    final posterPath = movie.posterPath;
    final imageUrl = (posterPath != null && posterPath.startsWith('http'))
        ? posterPath
        : 'assets/images/dog1.png';

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      elevation: 4,
      child: Row(
        children: [
          Container(
            width: 100,
            height: 150,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10),
                bottomLeft: Radius.circular(10),
              ),
              image: DecorationImage(
                image: imageUrl.startsWith('http')
                    ? NetworkImage(imageUrl)
                    : AssetImage(imageUrl) as ImageProvider<Object>,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      const SizedBox(width: 5),
                      Text(popularity, style: const TextStyle(fontSize: 16)),
                    ],
                  ),
                  const Spacer(),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: ElevatedButton(
                      onPressed: () async {
                        const imdbHomeUrl = 'https://www.imdb.com/';
                        await launchURL(context, imdbHomeUrl);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      child: const Text(
                        'View on IMDb',
                        style: TextStyle(fontSize: 14, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> launchURL(BuildContext context, String url) async {
    try {
      final uri = Uri.parse(url);
      if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open IMDb link')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error opening IMDb: $e')),
      );
    }
  }
}
