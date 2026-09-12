import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/utils/debouncer.dart';
import '../../../data/datasources/mock_local_data_source.dart';
import '../../../domain/entities/movie.dart';
import '../../blocs/search/search_bloc.dart';
import '../../blocs/search/search_state.dart';
import '../../widgets/cached_image.dart';
import '../../widgets/empty_view.dart';
import '../../widgets/error_view.dart';
import '../../widgets/shimmer_loading.dart';
import '../../widgets/trailer_player_modal.dart';
import '../details/movie_details_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final Debouncer _debouncer = Debouncer(milliseconds: 400);

  @override
  void initState() {
    super.initState();
    context.read<SearchBloc>().add(const QueryChangedEvent(''));
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debouncer.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    _debouncer.run(() {
      context.read<SearchBloc>().add(QueryChangedEvent(query));
    });
  }

  void _navigateToDetail(BuildContext context, Movie movie) {
    Navigator.of(context).push(MovieDetailsScreen.route(movie));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
      
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.darkCard,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: _onSearchChanged,
                  style: AppTypography.bodyLarge.copyWith(color: Colors.white, fontSize: 14),
                  decoration: InputDecoration(
                    hintText: 'Search for a show, movie, genre, etc.',
                    hintStyle: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary, fontSize: 13),
                    prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textSecondary, size: 22),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.close_rounded, color: AppColors.textSecondary, size: 18),
                            onPressed: () {
                              _searchController.clear();
                              context.read<SearchBloc>().add(const QueryChangedEvent(''));
                            },
                          )
                        : const Icon(Icons.mic_none_rounded, color: AppColors.textSecondary, size: 22),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  ),
                ),
              ),
            ),

          
            Expanded(
              child: BlocBuilder<SearchBloc, SearchState>(
                builder: (context, state) {
                  if (state is SearchLoading) {
                    return const SearchGridShimmer();
                  } else if (state is SearchError) {
                    return ErrorView(
                      message: state.message,
                      onRetry: () => context.read<SearchBloc>().add(QueryChangedEvent(_searchController.text)),
                    );
                  } else if (state is SearchEmpty) {
                    return EmptyView(
                      title: 'No Movies Found',
                      subtitle: 'We couldn\'t find any movies matching "${state.query}".',
                      icon: Icons.search_off_rounded,
                    );
                  } else if (state is SearchLoaded) {
              
                    return GridView.builder(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.all(12),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        childAspectRatio: 0.65,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                      ),
                      itemCount: state.results.length,
                      itemBuilder: (context, index) {
                        final m = state.results[index];
                        return GestureDetector(
                          onTap: () => _navigateToDetail(context, m),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: CachedImage(
                              imagePath: m.posterPath ?? m.backdropPath,
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                        );
                      },
                    );
                  } else if (state is SearchInitial) {
            
                    final items = state.suggestions.isNotEmpty
                        ? state.suggestions
                        : MockLocalDataSource().getMockPopularMovies();

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                          child: Text(
                            'Top Searches',
                            style: AppTypography.titleLarge.copyWith(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Expanded(
                          child: ListView.builder(
                            physics: const BouncingScrollPhysics(),
                            itemCount: items.length,
                            itemBuilder: (context, index) {
                              final movie = items[index];
                              return GestureDetector(
                                onTap: () => _navigateToDetail(context, movie),
                                child: Container(
                                  color: AppColors.darkCard,
                                  margin: const EdgeInsets.only(bottom: 4),
                                  child: Row(
                                    children: [
                                
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(2),
                                        child: CachedImage(
                                          imagePath: movie.backdropPath ?? movie.posterPath,
                                          width: 130,
                                          height: 76,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      const SizedBox(width: 14),

                                
                                      Expanded(
                                        child: Text(
                                          movie.title,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: AppTypography.titleMedium.copyWith(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),

                                  
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 16),
                                        child: GestureDetector(
                                          onTap: () => TrailerPlayerModal.show(context, movie),
                                          child: Container(
                                            width: 32,
                                            height: 32,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(color: Colors.white, width: 1.5),
                                            ),
                                            child: const Icon(
                                              Icons.play_arrow_rounded,
                                              color: Colors.white,
                                              size: 20,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
