import 'package:get/get.dart';

class Sizes {
  static final movieItemListRatioWithScreenHeight = 0.23;
  static final movieItemImageRatioWithImageHeight = 0.66;
  static get movieItemListHeight => Get.height * movieItemListRatioWithScreenHeight;
  static get movieItemListWidth => movieItemListHeight * movieItemImageRatioWithImageHeight;
}