import 'package:flutter/material.dart';
import '../../../constants/app_icons.dart';

class FavoriteBtnWidget extends StatelessWidget {
  final Function() favTapped;
  final bool isFavSelected;

  const FavoriteBtnWidget({
    required this.favTapped,
    required this.isFavSelected,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: favTapped,
      icon: Icon(
        isFavSelected ? AppIcons.favoriteIcon:AppIcons.favoriteOutlineRounded,
        // color: //Colors.red,
        size: 20,
        color: isFavSelected ? Colors.red : null,
      ),
    );
  }
}
