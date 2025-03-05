import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:now_movie/core/api/LocalStorageMovieApi.dart';
import 'package:now_movie/core/service/file_service.dart';

import '../../helper.dart';

void main() {
  test('Api should load json file properly', () async {
    Get.reset();
    Get.put<FileService>(ManualMockFileService());
    final api = Get.put(LocalStorageMovieApi());
    final movieList = await api.getMovieList();
    expect(movieList.length, 3);
  });
}