import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UserAvatar extends StatelessWidget {
  final String imagePath;
  final double radius;

  const UserAvatar({
    super.key,
    required this.imagePath,
    this.radius = 20,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius.r,
      backgroundColor: Colors.grey.shade300,
      backgroundImage: AssetImage(imagePath),
    );
  }
}