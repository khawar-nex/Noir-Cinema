import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const CinemaApp());
}

const _background = Color(0xFF090B0E);
const _surface = Color(0xFF14181D);
const _muted = Color(0xFF89919A);
const _accent = Color(0xFFC9F36A);

class Movie {
  const Movie({
    required this.title,
    required this.genre,
    required this.year,
    required this.rating,
    required this.duration,
    required this.synopsis,
    required this.posterUrl,
    required this.bannerUrl,
    required this.trailerUrl,
    required this.colors,
    required this.art,
  });

  final String title;
  final String genre;
  final int year;
  final String rating;
  final String duration;
  final String synopsis;
  final String posterUrl;
  final String bannerUrl;
  final String trailerUrl;
  final List<Color> colors;
  final IconData art;
}

const _movies = [
  Movie(
    title: 'Dune: Part Two',
    genre: 'Sci-Fi',
    year: 2024,
    rating: '8.8',
    duration: '2h 46m',
    synopsis: 'Paul Atreides unites with Chani and the Fremen while seeking revenge against the conspirators who destroyed his family.',
    posterUrl:
        'https://media.themoviedb.org/t/p/w500/6izwz7rsy95ARzTR3poZ8H6c5pp.jpg',
    bannerUrl:
        'https://media.themoviedb.org/t/p/w780/l6b9YZEokZl1nt7q0pprrur6btG.jpg',
    trailerUrl: 'https://www.youtube.com/watch?v=Way9Dexny3w',
    colors: [Color(0xFFB96835), Color(0xFF251922)],
    art: Icons.wb_twilight_rounded,
  ),
  Movie(
    title: 'Interstellar',
    genre: 'Sci-Fi',
    year: 2014,
    rating: '8.7',
    duration: '2h 49m',
    synopsis: 'A team of explorers travels beyond this galaxy to discover whether mankind has a future among the stars.',
    posterUrl:
        'https://media.themoviedb.org/t/p/w500/yQvGrMoipbRoddT0ZR8tPoR7NfX.jpg',
    bannerUrl:
        'https://media.themoviedb.org/t/p/w780/8sNiAPPYU14PUepFNeSNGUTiHW.jpg',
    trailerUrl: 'https://www.youtube.com/watch?v=zSWdZVtXT7E',
    colors: [Color(0xFF4F7198), Color(0xFF151B2C)],
    art: Icons.blur_on_rounded,
  ),
  Movie(
    title: 'The Batman',
    genre: 'Action',
    year: 2022,
    rating: '7.8',
    duration: '2h 56m',
    synopsis: 'Batman ventures into Gotham City’s underworld when a sadistic killer leaves behind a trail of cryptic clues.',
    posterUrl:
        'https://media.themoviedb.org/t/p/w500/74xTEgt7R36Fpooo50r9T25onhq.jpg',
    bannerUrl:
        'https://media.themoviedb.org/t/p/w780/rvtdN5XkWAfGX6xDuPL6yYS2seK.jpg',
    trailerUrl: 'https://www.youtube.com/watch?v=mqqft2x_Aa4',
    colors: [Color(0xFF843C3C), Color(0xFF17171D)],
    art: Icons.brightness_2_rounded,
  ),
  Movie(
    title: 'Spider-Man: Across the Spider-Verse',
    genre: 'Animation',
    year: 2023,
    rating: '8.6',
    duration: '2h 20m',
    synopsis: 'Miles Morales is catapulted across the multiverse, where he encounters a team of Spider-People.',
    posterUrl:
        'https://media.themoviedb.org/t/p/w500/8Vt6mWEReuy4Of61Lnj5Xj704m8.jpg',
    bannerUrl:
        'https://media.themoviedb.org/t/p/w780/kVd3a9YeLGkoeR50jGEXM6EqseS.jpg',
    trailerUrl: 'https://www.youtube.com/watch?v=shW9i6k8cB0',
    colors: [Color(0xFF8351B6), Color(0xFF1E2249)],
    art: Icons.blur_circular_rounded,
  ),
  Movie(
    title: 'Oppenheimer',
    genre: 'Drama',
    year: 2023,
    rating: '8.3',
    duration: '3h',
    synopsis: 'The story of J. Robert Oppenheimer and his role in the development of the atomic bomb.',
    posterUrl:
        'https://media.themoviedb.org/t/p/w500/8Gxv8gSFCU0XGDykEGv7zR1n2ua.jpg',
    bannerUrl:
        'https://media.themoviedb.org/t/p/w780/neeNHeXjMF5fXoCJRsOmkNGC7q.jpg',
    trailerUrl: 'https://www.youtube.com/watch?v=uYPbbksJxIg',
    colors: [Color(0xFFB76D3E), Color(0xFF29201C)],
    art: Icons.local_fire_department_rounded,
  ),
  Movie(
    title: 'Knives Out',
    genre: 'Mystery',
    year: 2019,
    rating: '7.9',
    duration: '2h 10m',
    synopsis: 'A detective investigates the death of a patriarch at a family gathering full of suspects.',
    posterUrl:
        'https://media.themoviedb.org/t/p/w500/pThyQovXQrw2m0s9x82twj48Jq4.jpg',
    bannerUrl:
        'https://media.themoviedb.org/t/p/w780/4HWAQu28e2yaWrtupFPGFkdNU7V.jpg',
    trailerUrl: 'https://www.youtube.com/watch?v=qGqiHJTsRkQ',
    colors: [Color(0xFF568270), Color(0xFF1B292B)],
    art: Icons.search_rounded,
  ),
];

class CinemaApp extends StatelessWidget {
  const CinemaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Noir Cinema',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: _background,
        colorScheme: const ColorScheme.dark(
          primary: _accent,
          surface: _surface,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const CinemaHome(),
    );
  }
}

class CinemaHome extends StatefulWidget {
  const CinemaHome({super.key});

  @override
  State<CinemaHome> createState() => _CinemaHomeState();
}

class _CinemaHomeState extends State<CinemaHome> {
  int _tab = 0;
  String _genre = 'All';
  String _query = '';
  String _sortOrder = 'Top rated';
  final Set<String> _watchlist = {};
  final Set<String> _watched = {};
  final Map<String, int> _ratings = {};

  List<Movie> get _filteredMovies {
    final movies = _movies.where((movie) {
      final matchesGenre = _genre == 'All' || movie.genre == _genre;
      final matchesQuery = movie.title.toLowerCase().contains(
        _query.trim().toLowerCase(),
      );
      final matchesTab =
          (_tab != 2 || _watchlist.contains(movie.title)) &&
          (_tab != 3 || _watched.contains(movie.title));
      return matchesGenre && matchesQuery && matchesTab;
    }).toList();

    switch (_sortOrder) {
      case 'Newest':
        movies.sort((first, second) => second.year.compareTo(first.year));
        break;
      case 'A–Z':
        movies.sort((first, second) => first.title.compareTo(second.title));
        break;
      default:
        movies.sort(
          (first, second) =>
              double.parse(second.rating).compareTo(double.parse(first.rating)),
        );
    }
    return movies;
  }

  void _toggleWatchlist(Movie movie) {
    setState(() {
      if (!_watchlist.add(movie.title)) {
        _watchlist.remove(movie.title);
      }
    });
  }

  void _toggleWatched(Movie movie) {
    setState(() {
      if (!_watched.add(movie.title)) {
        _watched.remove(movie.title);
      }
    });
  }

  void _rateMovie(Movie movie, int rating) {
    setState(() => _ratings[movie.title] = rating);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: IndexedStack(
          index: _tab,
          children: [
            _buildHome(),
            _buildExplore(),
            _buildWatchlist(),
            _buildWatched(),
            _buildProfile(),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        height: 72,
        backgroundColor: const Color(0xFF101317),
        indicatorColor: _accent.withValues(alpha: 0.13),
        selectedIndex: _tab,
        onDestinationSelected: (index) {
          setState(() {
            _tab = index;
            _genre = 'All';
            _query = '';
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore_rounded),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border_rounded),
            selectedIcon: Icon(Icons.bookmark_rounded),
            label: 'My list',
          ),
          NavigationDestination(
            icon: Icon(Icons.check_circle_outline_rounded),
            selectedIcon: Icon(Icons.check_circle_rounded),
            label: 'Watched',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildHome() {
    final featured = _movies.first;
    return CustomScrollView(
      key: const PageStorageKey('home'),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 16, 22, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _topBar(),
                const SizedBox(height: 26),
                _featuredCard(featured),
                const SizedBox(height: 27),
                _sectionHeading('Trending now', 'TOP PICKS'),
                const SizedBox(height: 15),
                SizedBox(
                  height: 238,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _movies.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 14),
                    itemBuilder: (context, index) =>
                        SizedBox(width: 142, child: _movieCard(_movies[index])),
                  ),
                ),
                const SizedBox(height: 27),
                _sectionHeading('Picked for you', 'JUST FOR YOU'),
                const SizedBox(height: 14),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(22, 0, 22, 24),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => _movieRow(_movies[index + 1]),
              childCount: _movies.length - 1,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildExplore() {
    return CustomScrollView(
      key: const PageStorageKey('explore'),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 24, 22, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _topBar(),
                const SizedBox(height: 28),
                const Text(
                  'Find your next\nfavorite film.',
                  style: TextStyle(
                    fontSize: 31,
                    height: 1.12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 22),
                _searchField(),
                const SizedBox(height: 20),
                _genreFilters(),
                const SizedBox(height: 22),
                _exploreHeader(),
                const SizedBox(height: 14),
              ],
            ),
          ),
        ),
        _movieGrid(_filteredMovies),
      ],
    );
  }

  Widget _buildWatchlist() {
    final movies = _filteredMovies;
    return CustomScrollView(
      key: const PageStorageKey('watchlist'),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 24, 22, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _topBar(),
                const SizedBox(height: 30),
                const Text(
                  'Your watchlist',
                  style: TextStyle(
                    fontSize: 29,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.8,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  '${_watchlist.length} ${_watchlist.length == 1 ? 'film' : 'films'} saved for later',
                  style: const TextStyle(color: _muted, fontSize: 14),
                ),
                const SizedBox(height: 21),
              ],
            ),
          ),
        ),
        movies.isEmpty
            ? SliverFillRemaining(
                hasScrollBody: false,
                child: _emptyState(
                  icon: Icons.bookmark_border_rounded,
                  title: 'Your list is waiting',
                  message: 'Save films you want to watch and find them here.',
                ),
              )
            : _movieGrid(movies),
      ],
    );
  }

  Widget _buildWatched() {
    final movies = _filteredMovies;
    return CustomScrollView(
      key: const PageStorageKey('watched'),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 24, 22, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _topBar(),
                const SizedBox(height: 30),
                const Text(
                  'Watched movies',
                  style: TextStyle(
                    fontSize: 29,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.8,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  '${_watched.length} ${_watched.length == 1 ? 'film' : 'films'} watched',
                  style: const TextStyle(color: _muted, fontSize: 14),
                ),
                const SizedBox(height: 21),
              ],
            ),
          ),
        ),
        movies.isEmpty
            ? SliverFillRemaining(
                hasScrollBody: false,
                child: _emptyState(
                  icon: Icons.check_circle_outline_rounded,
                  title: 'Nothing watched yet',
                  message: 'Mark a movie as watched to keep track of it here.',
                ),
              )
            : _movieGrid(movies),
      ],
    );
  }

  Widget _buildProfile() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 24, 22, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _topBar(),
          const SizedBox(height: 48),
          Center(
            child: Column(
              children: [
                Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                    color: _accent.withValues(alpha: 0.13),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.local_movies_rounded,
                    color: _accent,
                    size: 40,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Cinema lover',
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Your personal movie corner',
                  style: TextStyle(color: _muted),
                ),
              ],
            ),
          ),
          const SizedBox(height: 36),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: _surface,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Expanded(child: _stat('${_watchlist.length}', 'SAVED')),
                Container(width: 1, height: 42, color: Colors.white12),
                Expanded(child: _stat('${_watched.length}', 'WATCHED')),
                Container(width: 1, height: 42, color: Colors.white12),
                Expanded(child: _stat('${_ratings.length}', 'RATED')),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Text(
              'Movie artwork provided by TMDB.',
              style: TextStyle(color: _muted, fontSize: 11),
            ),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.info_outline_rounded, color: _accent),
            title: const Text('About Noir Cinema'),
            subtitle: const Text('A little home for movie lovers'),
            trailing: const Icon(Icons.chevron_right_rounded, color: _muted),
            onTap: () => showAboutDialog(
              context: context,
              applicationName: 'Noir Cinema',
              applicationVersion: '1.0',
              applicationLegalese: 'This product uses the TMDB API but is not endorsed or certified by TMDB.',
            ),
          ),
        ],
      ),
    );
  }

  Widget _topBar() {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: _accent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.movie_filter_rounded,
            color: _background,
            size: 22,
          ),
        ),
        const SizedBox(width: 11),
        const Text(
          'NOIR',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
          ),
        ),
        const Text(
          ' CINEMA',
          style: TextStyle(
            fontSize: 12,
            color: _muted,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.5,
          ),
        ),
        const Spacer(),
        IconButton(
          tooltip: 'Search movies',
          onPressed: () {
            setState(() {
              _tab = 1;
            });
          },
          icon: const Icon(Icons.search_rounded, color: Colors.white70),
        ),
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: const Color(0xFF262B30),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.person_rounded, size: 19, color: _accent),
        ),
      ],
    );
  }

  Widget _featuredCard(Movie movie) {
    return Container(
      height: 340,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: movie.colors,
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: _movieImage(movie.bannerUrl, movie, BoxFit.cover),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    const Color(0xFF090B0E).withValues(alpha: 0.18),
                    const Color(0xFF090B0E).withValues(alpha: 0.94),
                  ],
                  stops: const [0, 0.35, 1],
                ),
              ),
            ),
          ),
          Positioned(
            left: 18,
            top: 18,
            child: _label('FEATURED', _accent, _background),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.star_rounded, color: _accent, size: 17),
                    const SizedBox(width: 4),
                    Text(
                      movie.rating,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(width: 10),
                    const Text('•', style: TextStyle(color: _muted)),
                    const SizedBox(width: 10),
                    Text(
                      movie.year.toString(),
                      style: const TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(width: 10),
                    const Text('•', style: TextStyle(color: _muted)),
                    const SizedBox(width: 10),
                    Text(
                      movie.genre,
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
                const SizedBox(height: 9),
                Text(
                  movie.title,
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.7,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  movie.synopsis,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white70,
                    height: 1.4,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 15),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () => _showMovie(movie),
                        icon: const Icon(Icons.play_arrow_rounded, size: 21),
                        label: const Text('Explore film'),
                        style: FilledButton.styleFrom(
                          foregroundColor: _background,
                          backgroundColor: _accent,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    _watchButton(movie, filled: true),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeading(String title, String eyebrow) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          ),
        ),
        Text(
          eyebrow,
          style: const TextStyle(
            color: _muted,
            fontSize: 9,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }

  Widget _exploreHeader() {
    return Row(
      children: [
        Expanded(
          child: _sectionHeading(
            'All movies',
            '${_filteredMovies.length} FILMS',
          ),
        ),
        PopupMenuButton<String>(
          tooltip: 'Sort movies',
          onSelected: (order) => setState(() => _sortOrder = order),
          itemBuilder: (context) => const [
            PopupMenuItem(value: 'Top rated', child: Text('Top rated')),
            PopupMenuItem(value: 'Newest', child: Text('Newest')),
            PopupMenuItem(value: 'A–Z', child: Text('A–Z')),
          ],
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.sort_rounded, color: _accent, size: 19),
              const SizedBox(width: 4),
              Text(
                _sortOrder,
                style: const TextStyle(color: Colors.white70, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _movieCard(Movie movie) {
    return GestureDetector(
      onTap: () => _showMovie(movie),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: _poster(movie, showRating: true)),
          const SizedBox(height: 9),
          Text(
            movie.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 3),
          Text(
            '${movie.year}  •  ${movie.genre}',
            style: const TextStyle(color: _muted, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _poster(Movie movie, {bool showRating = false}) {
    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: movie.colors,
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: _movieImage(movie.posterUrl, movie, BoxFit.cover),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.08),
                    Colors.black.withValues(alpha: 0.82),
                  ],
                  stops: const [0, 0.4, 1],
                ),
              ),
            ),
          ),
          Positioned(
            left: 12,
            right: 12,
            bottom: 12,
            child: Text(
              movie.title.toUpperCase(),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13,
                height: 1.08,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.4,
                shadows: [Shadow(color: Colors.black54, blurRadius: 8)],
              ),
            ),
          ),
          if (showRating)
            Positioned(
              top: 9,
              left: 9,
              child: _label('★ ${movie.rating}', Colors.black87, Colors.white),
            ),
        ],
      ),
    );
  }

  Widget _movieBanner(Movie movie) {
    return Container(
      height: 178,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: movie.colors,
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: _movieImage(movie.bannerUrl, movie, BoxFit.cover),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    const Color(0xFF090B0E).withValues(alpha: 0.88),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 15,
            top: 14,
            child: _label('CINEMA SPOTLIGHT', _accent, _background),
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 14,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  movie.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 23,
                    height: 1.05,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                    shadows: [Shadow(color: Colors.black54, blurRadius: 8)],
                  ),
                ),
                const SizedBox(height: 7),
                Row(
                  children: [
                    const Icon(Icons.star_rounded, color: _accent, size: 15),
                    const SizedBox(width: 4),
                    Text(
                      movie.rating,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 9),
                    Text(
                      '${movie.year}  •  ${movie.genre}  •  ${movie.duration}',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _movieImage(String url, Movie movie, BoxFit fit) {
    return Image.network(
      url,
      fit: fit,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return _artworkFallback(movie);
      },
      errorBuilder: (context, error, stackTrace) => _artworkFallback(movie),
    );
  }

  Widget _artworkFallback(Movie movie) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: movie.colors,
        ),
      ),
      child: Center(
        child: Icon(
          movie.art,
          size: 80,
          color: Colors.white.withValues(alpha: 0.28),
        ),
      ),
    );
  }

  Widget _movieRow(Movie movie) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _showMovie(movie),
        child: Row(
          children: [
            SizedBox(width: 73, height: 88, child: _poster(movie)),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${movie.year}  •  ${movie.genre}  •  ${movie.duration}',
                    style: const TextStyle(color: _muted, fontSize: 11),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded, color: _accent, size: 15),
                      const SizedBox(width: 3),
                      Text(
                        movie.rating,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            _watchButton(movie),
          ],
        ),
      ),
    );
  }

  Widget _searchField() {
    return TextField(
      onChanged: (value) => setState(() => _query = value),
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: 'Search movies, genres...',
        hintStyle: const TextStyle(color: _muted, fontSize: 14),
        prefixIcon: const Icon(Icons.search_rounded, color: _muted),
        filled: true,
        fillColor: _surface,
        contentPadding: const EdgeInsets.symmetric(vertical: 15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _genreFilters() {
    const genres = ['All', 'Action', 'Sci-Fi', 'Drama', 'Animation', 'Mystery'];
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: genres.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final genre = genres[index];
          final selected = _genre == genre;
          return ChoiceChip(
            label: Text(genre),
            selected: selected,
            onSelected: (_) => setState(() => _genre = genre),
            showCheckmark: false,
            labelStyle: TextStyle(
              color: selected ? _background : Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
            backgroundColor: _surface,
            selectedColor: _accent,
            side: BorderSide.none,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          );
        },
      ),
    );
  }

  Widget _movieGrid(List<Movie> movies) {
    if (movies.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: _emptyState(
          icon: Icons.local_movies_outlined,
          title: 'No films found',
          message: 'Try another title or choose a different genre.',
        ),
      );
    }
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(22, 0, 22, 28),
      sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate(
          (context, index) => _movieCard(movies[index]),
          childCount: movies.length,
        ),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 17,
          crossAxisSpacing: 14,
          childAspectRatio: 0.61,
        ),
      ),
    );
  }

  Widget _watchButton(Movie movie, {bool filled = false}) {
    final saved = _watchlist.contains(movie.title);
    return Material(
      color: filled ? Colors.white.withValues(alpha: 0.13) : _surface,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _toggleWatchlist(movie),
        child: SizedBox(
          width: 43,
          height: 43,
          child: Icon(
            saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
            size: 20,
            color: saved ? _accent : Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _label(String text, Color background, Color foreground) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: foreground,
          fontSize: 9,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.6,
        ),
      ),
    );
  }

  Widget _emptyState({
    required IconData icon,
    required String title,
    required String message,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(34),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: _muted),
            const SizedBox(height: 14),
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: _muted, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }

  Widget _stat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: _accent,
            fontSize: 25,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: _muted,
            fontSize: 9,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.6,
          ),
        ),
      ],
    );
  }

  Widget _ratingSelector(Movie movie, StateSetter setModalState) {
    final rating = _ratings[movie.title] ?? 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text(
              'YOUR RATING',
              style: TextStyle(
                color: _muted,
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
              ),
            ),
            const Spacer(),
            Text(
              rating == 0 ? 'Not rated' : '$rating / 5',
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(5, (index) {
            final stars = index + 1;
            return IconButton(
              tooltip: 'Rate $stars stars',
              visualDensity: VisualDensity.compact,
              onPressed: () {
                _rateMovie(movie, stars);
                setModalState(() {});
              },
              icon: Icon(
                stars <= rating
                    ? Icons.star_rounded
                    : Icons.star_border_rounded,
                color: _accent,
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _watchedControl(Movie movie, StateSetter setModalState) {
    final watched = _watched.contains(movie.title);
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () {
          _toggleWatched(movie);
          setModalState(() {});
        },
        icon: Icon(
          watched ? Icons.check_circle_rounded : Icons.check_circle_outline,
        ),
        label: Text(watched ? 'Remove from watched' : 'Mark as watched'),
        style: OutlinedButton.styleFrom(
          foregroundColor: watched ? _accent : Colors.white70,
          side: const BorderSide(color: Colors.white24),
          padding: const EdgeInsets.symmetric(vertical: 11),
        ),
      ),
    );
  }

  Future<void> _openTrailer(Movie movie) async {
    final messenger = ScaffoldMessenger.of(context);
    Navigator.of(context).pop();

    try {
      final opened = await launchUrl(
        Uri.parse(movie.trailerUrl),
        mode: LaunchMode.externalApplication,
      );
      if (!opened && mounted) {
        messenger.showSnackBar(
          SnackBar(content: Text('Could not open ${movie.title} trailer.')),
        );
      }
    } on PlatformException catch (error) {
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              error.message == null
                  ? 'Could not open ${movie.title} trailer.'
                  : 'Could not open trailer: ${error.message}',
            ),
          ),
        );
      }
    }
  }

  void _showMovie(Movie movie) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: _surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 38,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                _movieBanner(movie),
                const SizedBox(height: 22),
                const Text(
                  'SYNOPSIS',
                  style: TextStyle(
                    color: _muted,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.3,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  movie.synopsis,
                  style: const TextStyle(color: Colors.white70, height: 1.55),
                ),
                const SizedBox(height: 12),
                _ratingSelector(movie, setModalState),
                const SizedBox(height: 8),
                _watchedControl(movie, setModalState),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () => _openTrailer(movie),
                        icon: const Icon(Icons.play_arrow_rounded),
                        label: const Text('Watch trailer'),
                        style: FilledButton.styleFrom(
                          foregroundColor: _background,
                          backgroundColor: _accent,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    OutlinedButton.icon(
                      onPressed: () {
                        _toggleWatchlist(movie);
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        _watchlist.contains(movie.title)
                            ? Icons.bookmark_rounded
                            : Icons.bookmark_add_outlined,
                      ),
                      label: Text(
                        _watchlist.contains(movie.title) ? 'Saved' : 'My list',
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: _accent,
                        side: const BorderSide(color: Colors.white24),
                        padding: const EdgeInsets.symmetric(
                          vertical: 13,
                          horizontal: 15,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
