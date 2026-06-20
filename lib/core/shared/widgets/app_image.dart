import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';

class AppImage extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;

  const AppImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      width: width,
      height: height,
      fit: fit,
      placeholder: (_, __) => Container(
        color: context.theme.colorScheme.surfaceContainerHighest,
      ),
      errorWidget: (_, __, ___) => Icon(
        Icons.broken_image,
        color: context.theme.colorScheme.error,
      ),
    );
  }
}
