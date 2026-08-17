import 'package:cinemapedia/domain/entities/entities.dart';
import 'package:cinemapedia/infrastructure/models/moviedb/moviedb_video.dart';

class VideoMapper {
  static Video videoDBToEntity(Result videoDB) => Video(
    id: videoDB.id,
    name: videoDB.name,
    youtubeKey: videoDB.key,
    publishedAt: videoDB.publishedAt,
  );
}
