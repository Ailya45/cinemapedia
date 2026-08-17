import 'package:cinemapedia/config/helpers/humans_format.dart';
import 'package:flutter/material.dart';

class MovieRating extends StatelessWidget {
  const MovieRating({
    super.key,
    required this.voteAverage,
  });

  final double voteAverage;

  @override
  Widget build(BuildContext context) {
    final textStyles = Theme.of(context).textTheme;
    return SizedBox(
      width: 140,
      child: Row(
        children: [
          Icon(Icons.star_half_outlined, color: Colors.yellow.shade800),
          const SizedBox(width: 3),
          Text(
            HumansFormat.number(voteAverage, 1),
            style: textStyles.bodySmall?.copyWith(color: Colors.yellow.shade800),
          ),
          // const SizedBox(width: 10),
          // Text('${movies.popularity}', style: textStyle.bodySmall),
        ],
      ),
    );
  }
}
