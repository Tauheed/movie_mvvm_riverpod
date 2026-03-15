import 'package:flutter/material.dart';
import 'package:movie_mvvm_riverpod/features/movie/models/movies_model.dart';
import '../../../constants/app_constants.dart';
import '../../../constants/app_icons.dart';
import '../../../custom_widgets/cached_image_widget.dart';
import 'favorite_btn_widget.dart';
import 'genres_list_widget.dart';

class MoviesWidget extends StatelessWidget {
  final MoviesModel movieObj;
  final Function() tappedMovie;
  final Function() favBtnTapped;
  const MoviesWidget({
    required this.movieObj,
    required this.tappedMovie,
    required this.favBtnTapped,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Material(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12.0),
        child: InkWell(
          borderRadius: BorderRadius.circular(12.0),
          onTap: tappedMovie,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: IntrinsicWidth(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12.0),
                    child: CachedImageWidget(
                      imgUrl:
                          'https://image.tmdb.org/t/p/w500/${movieObj.backdropPath}',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          movieObj.title ?? "Unknown",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 20),
                            SizedBox(width: 5),
                            Text("${movieObj.voteAverage?.toStringAsFixed(1) ?? "Unknown"}/10"),
                          ],
                        ),
                        const SizedBox(height: 10),
                        GenresListWidget(genreId: movieObj.genreIds),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(
                              AppIcons.watchLaterOutlined,
                              size: 20,
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              movieObj.releaseDate ?? "Unknown",
                              style: TextStyle(color: Colors.grey),
                            ),
                            const Spacer(),
                            FavoriteBtnWidget(
                              isFavSelected: movieObj.isFavorite,
                              favTapped: favBtnTapped,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
