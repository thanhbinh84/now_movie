import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:now_movie/core/api/LocalStorageMovieApi.dart';
import 'package:now_movie/core/service/file_service.dart';

import '../../helper.dart';

void main() {
  test('File service should return correct file path', () async {
    final fileService = FileService();
    expect(fileService.movieFilePath, defaultMovieFilePath);
  });
}