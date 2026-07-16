import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/app_colors.dart';

class RatingWidget extends StatelessWidget {
  final double rating;
  final double itemSize;
  final bool ignoreGestures;
  final Function(double)? onRatingUpdate;

  const RatingWidget({
    Key? key,
    required this.rating,
    this.itemSize = 18.0,
    this.ignoreGestures = true,
    this.onRatingUpdate,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return RatingBar.builder(
      initialRating: rating,
      minRating: 1,
      direction: Axis.horizontal,
      allowHalfRating: true,
      itemCount: 5,
      itemSize: itemSize.r,
      ignoreGestures: ignoreGestures,
      itemPadding: const EdgeInsets.symmetric(horizontal: 1.0),
      itemBuilder: (context, _) => const Icon(
        Icons.star_rounded,
        color: AppColors.secondary,
      ),
      onRatingUpdate: onRatingUpdate ?? (_) {},
    );
  }
}
