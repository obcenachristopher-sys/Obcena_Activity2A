import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:obcena_mobprog/constants.dart';
import 'package:obcena_mobprog/widgets/custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.timeAgo = '',
    this.avatarImage,
    this.icon = Icons.notifications,
    this.iconColor = fbPrimary,
    this.showMenuIcon = true,
  });

  final String name;
  final String post;
  final String description;
  final String timeAgo;
  final String? avatarImage;
  final IconData icon;
  final Color iconColor;
  final bool showMenuIcon;

  ImageProvider? _resolveImageProvider(String? path) {
    if (path == null || path.trim().isEmpty) {
      return null;
    }
    final trimmed = path.trim();
    if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
      return NetworkImage(trimmed);
    }
    return AssetImage(trimmed);
  }

  Widget _buildLeadingIcon() {
    final provider = _resolveImageProvider(avatarImage);
    final radius = ScreenUtil().setSp(22);

    if (provider == null) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: iconColor.withValues(alpha: 0.15),
        child: Icon(
          icon,
          color: iconColor,
          size: radius,
        ),
      );
    }

    return Stack(
      clipBehavior: Clip.none,
      children: [
        CircleAvatar(
          radius: radius,
          backgroundColor: fbLightPrimary,
          backgroundImage: provider,
          onBackgroundImageError: (_, _) {},
        ),
        Positioned(
          right: -2,
          bottom: -2,
          child: Container(
            padding: EdgeInsets.all(ScreenUtil().setSp(4)),
            decoration: BoxDecoration(
              color: iconColor,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 1.5),
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: ScreenUtil().setSp(10),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLeadingIcon(),
          SizedBox(width: ScreenUtil().setWidth(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(16),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                SizedBox(height: ScreenUtil().setHeight(2)),
                CustomText(
                  text: post,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                ),
                SizedBox(height: ScreenUtil().setHeight(2)),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black87,
                  fontStyle: FontStyle.italic,
                ),
                if (timeAgo.isNotEmpty) ...[
                  SizedBox(height: ScreenUtil().setHeight(3)),
                  CustomText(
                    text: timeAgo,
                    fontSize: ScreenUtil().setSp(10),
                    color: Colors.grey,
                  ),
                ],
              ],
            ),
          ),
          if (showMenuIcon) const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}