import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PostImageWidget extends StatelessWidget {
  final String imagePath;
  final double? height;
  final double borderRadius;
  final BoxFit fit;

  const PostImageWidget({
    super.key,
    required this.imagePath,
    this.height,
    this.borderRadius = 8,
    this.fit = BoxFit.fitWidth,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius.r),
      child: SizedBox(
        width: double.infinity,
        height: height != null ? height!.h : null,
        child: Image.asset(
          imagePath,
          fit: fit,
        ),
      ),
    );
  }
}