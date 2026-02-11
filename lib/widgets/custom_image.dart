import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shimmer/shimmer.dart';

import '../utils/k_images.dart';

class CustomImage extends StatelessWidget {
  const CustomImage({
    super.key,
    required this.path,
    this.fit = BoxFit.cover,
    this.height,
    this.width,
    this.color,
    this.isFile = false,
  });

  final String? path;
  final BoxFit fit;
  final double? height, width;
  final Color? color;
  final bool isFile;

  bool get _isNetwork =>
      path != null && (path!.startsWith("http") || path!.startsWith("https"));

  bool get _isSvg => path != null && path!.toLowerCase().endsWith(".svg");

  @override
  Widget build(BuildContext context) {
    if (path == null || path!.isEmpty) {
      return _errorWidget();
    }

    // ---------- 1. FILE IMAGE ----------
    if (isFile) {
      return Image.file(
        File(path!),
        fit: fit,
        height: height,
        width: width,
        color: color,
        errorBuilder: (_, __, ___) => _errorWidget(),
      );
    }

    // ---------- 2. SVG IMAGE ----------
    if (_isSvg) {
      if (_isNetwork) {
        return SvgPicture.network(
          path!,
          height: height,
          width: width,
          fit: fit,
          color: color,
          placeholderBuilder: (_) => _shimmerWidget(),
          errorBuilder: (_, __, ___) => _errorWidget(),
        );
      } else {
        return SvgPicture.asset(
          path!,
          height: height,
          width: width,
          fit: fit,
          color: color,
          placeholderBuilder: (_) => _shimmerWidget(),
          errorBuilder: (_, __, ___) => _errorWidget(),
        );
      }
    }

    // ---------- 3. NETWORK IMAGE ----------
    if (_isNetwork) {
      return CachedNetworkImage(
        imageUrl: path!,
        fit: fit,
        height: height,
        width: width,
        color: color,
        placeholder: (_, __) => _shimmerWidget(),
        errorWidget: (_, __, ___) => _errorWidget(),
        fadeInDuration: const Duration(milliseconds: 150),
      );
    }

    // ---------- 4. LOCAL ASSET IMAGE ----------
    return Image.asset(
      path!,
      fit: fit,
      height: height,
      width: width,
      color: color,
      errorBuilder: (_, __, ___) => _errorWidget(),
    );
  }

  // ---------- SHIMMER PLACEHOLDER ----------
  Widget _shimmerWidget() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        height: height ?? 50,
        width: width ?? 50,
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  // ---------- ERROR PLACEHOLDER ----------
  Widget _errorWidget() {
    return Container(
      height: height ?? 50,
      width: width ?? 50,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Image.asset(
        KImages.placeholder,
        height: 50,
        width: 50,
        fit: BoxFit.cover,
      ),
    );
  }
}

///Page Transition Function

PageRouteBuilder slideTransitionRoute(Widget page, RouteSettings settings) {
  return PageRouteBuilder(
    settings: settings,
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(1.0, 0.0); // Right → Left
      const end = Offset.zero;

      var tween = Tween(
        begin: begin,
        end: end,
      ).chain(CurveTween(curve: Curves.easeInOut));

      return SlideTransition(position: animation.drive(tween), child: child);
    },
  );
}
