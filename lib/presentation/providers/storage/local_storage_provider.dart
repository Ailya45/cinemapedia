import 'package:cinemapedia/infrastructure/datasources/drift_datasouerce.dart';
import 'package:cinemapedia/infrastructure/repositories/local_storage_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final localStorageRepositoryProvider = Provider((ref) {
  return LocalStorageRepositoryImpl(DriftDatasource());
});
