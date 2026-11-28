import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:material_ui/material_ui.dart';

import 'package:obcena_mobprog/constants.dart';

import 'package:obcena_mobprog/widgets/custom_text.dart';

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,

    required this.name,

    required this.post,

    required this.description,

    this.timeAgo = 'Just now',

    this.avatarImage,

    this.icon = Icons.notifications,

    this.iconColor = fbPrimary,
  });

  final String name;

  final String post;

  final String description;

  final String timeAgo;

  final String? avatarImage;

  final IconData icon;

  final Color iconColor;

  Widget _buildLeadingIcon() {
    final hasImage = avatarImage != null && avatarImage!.isNotEmpty;

    if (!hasImage) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(22),

        backgroundColor: iconColor.withValues(alpha: 0.15),

        child: Icon(icon, color: iconColor, size: ScreenUtil().setSp(22)),
      );
    }

    return Stack(
      clipBehavior: Clip.none,

      children: [
        CircleAvatar(
          radius: ScreenUtil().setSp(22),

          backgroundColor: fbLightPrimary,

          backgroundImage: AssetImage(avatarImage!),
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
                  text: 'Post: $post',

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

                SizedBox(height: ScreenUtil().setHeight(3)),

                CustomText(
                  text: timeAgo,

                  fontSize: ScreenUtil().setSp(10),

                  color: Colors.grey,
                ),
              ],
            ),
          ),

          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
