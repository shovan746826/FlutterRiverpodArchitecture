import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomImageView extends StatelessWidget {
  final String? imagePath;
  final double? height;
  final double? width;
  final Color? color;
  final BoxFit fit;
  final Alignment alignment;
  final EdgeInsetsGeometry? margin;
  final BorderRadius? radius;
  final BoxBorder? border;
  final VoidCallback? onTap;

  final Widget? placeHolderWidget;

  const CustomImageView({
    super.key,
    required this.imagePath,
    this.height,
    this.width,
    this.color,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.margin,
    this.radius,
    this.border,
    this.onTap,
    this.placeHolderWidget,
  });

  @override
  Widget build(BuildContext context) {
    Widget child = _buildImageView();

    if (border != null) {
      child = Container(
        decoration: BoxDecoration(border: border, borderRadius: radius),
        child: child,
      );
    }

    if (radius != null) {
      child = ClipRRect(
        borderRadius: radius ?? BorderRadius.zero,
        child: child,
      );
    }

    if (onTap != null) {
      child = InkWell(onTap: onTap, child: child);
    }

    if (margin != null) {
      child = Padding(padding: margin!, child: child);
    }

    return Align(alignment: alignment, child: child);
  }

  Widget _buildImageView() {
    if (imagePath == null || imagePath!.isEmpty) {
      return _buildPlaceHolder();
    }

    switch (imagePath!.imageType) {
      case ImageType.svg:
        return _buildSvg();
      case ImageType.file:
        return _buildFile();
      case ImageType.gif:
        return _buildGif();
      case ImageType.network:
        return _buildNetwork();
      case ImageType.png:
      case ImageType.unknown:
        return _buildAsset();
    }
  }

  Widget _buildSvg() {
    if (imagePath!.startsWith('http')) {
      return SvgPicture.network(
        imagePath!,
        height: height,
        width: width,
        fit: fit,
        colorFilter: _svgColorFilter,
        placeholderBuilder: (_) => _buildPlaceHolder(),
      );
    } else {
      return SvgPicture.asset(
        imagePath!,
        height: height,
        width: width,
        fit: fit,
        colorFilter: _svgColorFilter,
      );
    }
  }

  Widget _buildAsset() {
    return Image.asset(
      imagePath!,
      height: height,
      width: width,
      fit: fit,
      color: color,
      errorBuilder: (_, _, _) => _buildError(),
    );
  }

  Widget _buildFile() {
    return Image.file(
      _file,
      height: height,
      width: width,
      fit: fit,
      color: color,
      errorBuilder: (_, _, _) => _buildError(),
    );
  }

  /// GIF loader (network / file / asset)
  Widget _buildGif() {
    if (imagePath!.startsWith('http')) {
      // Network GIF: use Image.network for full animation
      return Image.network(
        imagePath!,
        height: height,
        width: width,
        fit: fit,
        color: color,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return _buildPlaceHolder();
        },
        errorBuilder: (_, _, _) => _buildError(),
      );
    } else if (imagePath!.startsWith('file://') || imagePath!.startsWith('/')) {
      return Image.file(
        _file,
        height: height,
        width: width,
        fit: fit,
        color: color,
        errorBuilder: (_, _, _) => _buildError(),
      );
    } else {
      return Image.asset(
        imagePath!,
        height: height,
        width: width,
        fit: fit,
        color: color,
        errorBuilder: (_, _, _) => _buildError(),
      );
    }
  }

  /// Network loader for PNG/JPG
  Widget _buildNetwork() {
    if (imagePath!.endsWith('.gif')) {
      return _buildGif();
    }

    if (imagePath!.endsWith('.svg')) {
      return SvgPicture.network(
        imagePath!,
        height: height,
        width: width,
        fit: BoxFit.contain,
        colorFilter: _svgColorFilter,
        placeholderBuilder: (_) => _buildPlaceHolder(),
      );
    }

    return CachedNetworkImage(
      imageUrl: imagePath!,
      height: height,
      width: width,
      fit: fit,
      color: color,
      placeholder: (_, _) => _buildPlaceHolder(),
      errorWidget: (_, _, _) => _buildError(),
    );
  }

  ColorFilter? get _svgColorFilter =>
      color == null ? null : ColorFilter.mode(color!, BlendMode.srcIn);

  File get _file => imagePath!.startsWith('file://')
      ? File.fromUri(Uri.parse(imagePath!))
      : File(imagePath!);

  Widget _buildPlaceHolder() =>
      placeHolderWidget ?? SizedBox(height: height, width: width);

  Widget _buildError() {
    return SizedBox(
      height: height ?? 40,
      width: width,
      child: Icon(Icons.broken_image_outlined, color: color ?? Colors.grey),
    );
  }
}

extension ImageTypeExtension on String {
  ImageType get imageType {
    if (startsWith('http')) return ImageType.network;
    if (endsWith('.svg')) return ImageType.svg;
    if (startsWith('file://') || startsWith('/')) return ImageType.file;
    if (endsWith('.gif')) return ImageType.gif;
    if (endsWith('.png') || endsWith('.jpg') || endsWith('.jpeg')) {
      return ImageType.png;
    }
    return ImageType.unknown;
  }
}

enum ImageType { svg, png, network, file, gif, unknown }
