import 'package:flutter/material.dart';
import 'package:movie_mvvm_riverpod/utils/genre_util.dart';

import '../../../constants/app_constants.dart';

class GenresListWidget extends StatelessWidget {
  final List<int>? genreId;
  const GenresListWidget({this.genreId, super.key});

  @override
  Widget build(BuildContext context) {
    final genreNameList = GenreUtil.genreUtilFunction(genreId ?? []);
    return Wrap(
      children: List.generate(
        genreNameList.length,
        (index) => chipWidget(
            genreName: genreNameList[index], context: context),
      ),
    );
  }

  Widget chipWidget(
      {required String genreName, required BuildContext context}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: Theme.of(context).colorScheme.surface.withOpacity(0.2),
          border: Border.all(
            color: Theme.of(context).colorScheme.surface,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          child: Text(
            genreName,
            style: TextStyle(
                color: Theme.of(context).colorScheme.onSurface, fontSize: 14),
          ),
        ),
      ),
    );
  }
}
