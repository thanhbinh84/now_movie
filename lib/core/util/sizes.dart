import 'package:get/get.dart';

const movieItemListRatioWithScreenHeight = 0.23;
const movieItemImageRatioWithImageHeight = 0.66;

class Sizes {
  static get movieItemListHeight => Get.height * movieItemListRatioWithScreenHeight;

  static get movieItemListWidth => movieItemListHeight * movieItemImageRatioWithImageHeight;
}
