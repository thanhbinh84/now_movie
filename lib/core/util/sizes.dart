import 'package:get/get.dart';

const movieItemListRatioWithScreenHeight = 0.23;
const movieItemImageRatioWithImageHeight = 0.66;
const double paddingXS = 5;
const double paddingS = 10;
const double paddingM = 15;
const double paddingL = 25;
// TODO update when rotate
class Sizes {
  static get movieItemListHeight => Get.height * movieItemListRatioWithScreenHeight;

  static get movieItemListWidth => movieItemListHeight * movieItemImageRatioWithImageHeight;
}
