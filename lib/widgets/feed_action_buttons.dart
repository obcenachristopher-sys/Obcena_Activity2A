import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:obcena_mobprog/constants.dart';
import 'package:obcena_mobprog/widgets/custom_text.dart';

class LikeActionButton extends StatelessWidget {
  final int likeCount;
  final bool isLiked;
  final VoidCallback onPressed;

  const LikeActionButton({
    super.key,
    required this.likeCount,
    required this.isLiked,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(Icons.thumb_up, color: isLiked ? fbPrimary : fbDarkPrimary),
      label: CustomText(
        text: likeCount.toString(),
        fontSize: ScreenUtil().setSp(12),
        color: fbDarkPrimary,
      ),
    );
  }
}

class CommentActionButton extends StatelessWidget {
  final VoidCallback onPressed;

  const CommentActionButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(Icons.chat_bubble_outline, color: fbDarkPrimary),
      label: CustomText(
        text: 'Comment',
        fontSize: ScreenUtil().setSp(12),
        color: fbDarkPrimary,
      ),
    );
  }
}
