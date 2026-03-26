import 'dart:math';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:now_movie/core/model/movie.dart';
import 'package:now_movie/core/util/sizes.dart';
import 'package:now_movie/core/widget/base_screen.dart';
import 'package:now_movie/movie/movie_controller.dart';

class MovieScreen extends GetView<MovieController> {
  const MovieScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final movie = controller.movie.value;

      return PopScope(
        canPop: false,
        onPopInvoked: (didPop) {
          if (didPop) return;
          controller.closeScreen();
        },
        child: LandscapeLayoutFreezer(
          // Dùng phiên bản Freezer mới
          child: GestureDetector(
            onTap: controller.closeScreen,
            child: BaseScreen(
              controller: controller,
              SingleChildScrollView(
                  child: Column(
                children: [
                  CachedNetworkImage(
                    fit: BoxFit.fitWidth,
                    width: MediaQuery.of(context).size.width,
                    imageUrl: movie.backdrop,
                  ),
                ],
              )),
            ),
          ),
        ),
      );
    });
  }
}

// Stateful wrapper để giữ layout nằm ngang hoàn hảo
class LandscapeLayoutFreezer extends StatefulWidget {
  final Widget child;

  const LandscapeLayoutFreezer({super.key, required this.child});

  @override
  State<LandscapeLayoutFreezer> createState() => _LandscapeLayoutFreezerState();
}

class _LandscapeLayoutFreezerState extends State<LandscapeLayoutFreezer> {
  Size? _landscapeSize;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final size = MediaQuery.of(context).size;

    // Lưu lại kích thước lúc đang ở Landscape
    if (size.width > size.height && _landscapeSize == null) {
      _landscapeSize = size;
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentSize = MediaQuery.of(context).size;
    final isPortrait = currentSize.height > currentSize.width;

    final targetWidth = _landscapeSize?.width ?? max(currentSize.width, currentSize.height);
    final targetHeight = _landscapeSize?.height ?? min(currentSize.width, currentSize.height);

    Widget content = OverflowBox(
      minWidth: targetWidth,
      maxWidth: targetWidth,
      minHeight: targetHeight,
      maxHeight: targetHeight,
      alignment: Alignment.center,
      child: widget.child,
    );

    // Ép các Widget con luôn nhận kích thước ngang
    content = MediaQuery(
      data: MediaQuery.of(context).copyWith(
        size: Size(targetWidth, targetHeight),
      ),
      child: content,
    );

    // BÍ QUYẾT: Khi OS đã chuyển thành dọc, ta phải xoay ngược Widget lại 90 độ
    // để nó vừa vặn hoàn hảo vào khung hình dọc mà trông vẫn như đang nằm ngang.
    if (isPortrait) {
      content = Transform.rotate(
        angle: -pi / 2, // Thay đổi thành pi/2 nếu bạn thấy chiều xoay bị ngược
        alignment: Alignment.center,
        child: content,
      );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(child: content),
    );
  }
}

// ... DetailsView and TextBox classes remain the same

class DetailsView extends StatelessWidget {
  final Movie movie;

  const DetailsView(this.movie, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(paddingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(movie.title,
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
          SizedBox(height: paddingL),
          Row(children: movie.genreList.map((genre) => TextBox(genre.name)).toList()),
          SizedBox(height: paddingM),
          Row(
            children: [
              TextBox(movie.length),
              TextBox(movie.imdbRating.toString()),
              TextBox(movie.classification)
            ],
          ),
          SizedBox(height: paddingL),
          Text(movie.description,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white))
        ],
      ),
    );
  }
}

class TextBox extends StatelessWidget {
  final String text;

  const TextBox(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: MovieController.to.simulateLoading,
      child: Container(
        padding: EdgeInsets.all(paddingXS),
        margin: EdgeInsets.only(right: paddingXS),
        decoration: BoxDecoration(
            color: Color.fromRGBO(65, 65, 65, 1),
            borderRadius: BorderRadius.all(Radius.circular(5))),
        child: Text(
          text,
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(color: Color.fromRGBO(198, 198, 198, 1)),
        ),
      ),
    );
  }
}
