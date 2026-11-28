import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:obcena_mobprog/constants.dart';
import 'package:obcena_mobprog/widgets/custom_text.dart';

class NewsfeedCard extends StatefulWidget {
  const NewsfeedCard({
    super.key,
    required this.userName,
    this.profileImage,
    this.commentAvatar,
    required this.postContent,
    this.date = '',
    this.numOfLikes = 0,
    this.postImage,
  });
  final String userName;
  final String? profileImage;
  final String? commentAvatar;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? postImage;
  @override
  State<NewsfeedCard> createState() => _NewsfeedCardState();
}

class _NewsfeedCardState extends State<NewsfeedCard> {
  late int _likesCount;
  bool _isLiked = false;
  @override
  void initState() {
    super.initState();
    _likesCount = widget.numOfLikes;
  }

  @override
  void didUpdateWidget(covariant NewsfeedCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.numOfLikes != widget.numOfLikes) {
      _likesCount = widget.numOfLikes + (_isLiked ? 1 : 0);
    }
  }

  void _toggleLike() {
    setState(() {
      if (_isLiked) {
        _isLiked = false;
        _likesCount--;
      } else {
        _isLiked = true;
        _likesCount++;
      }
    });
  }

  Widget _buildUserAvatar({String? imagePath, required double radius}) {
    final hasImage = imagePath != null && imagePath.isNotEmpty;
    final scaledRadius = ScreenUtil().setSp(radius);
    return CircleAvatar(
      radius: scaledRadius,
      backgroundColor: fbLightPrimary,
      backgroundImage: hasImage ? AssetImage(imagePath) : null,
      child: !hasImage
          ? Icon(Icons.person, color: Colors.white, size: scaledRadius)
          : null,
    );
  }

  Widget _buildPostImage() {
    final imagePath = widget.postImage;
    if (imagePath == null || imagePath.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      children: [
        SizedBox(height: ScreenUtil().setHeight(10)),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: ScreenUtil().setHeight(450),
              ),
              child: Image.asset(
                imagePath,
                width: double.infinity,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: double.infinity,
                    height: ScreenUtil().setHeight(180),
                    color: Colors.grey[200],
                    alignment: Alignment.center,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.broken_image_outlined,
                          color: Colors.grey[600],
                          size: ScreenUtil().setSp(28),
                        ),
                        SizedBox(height: ScreenUtil().setHeight(4)),
                        CustomText(
                          text: 'Image unavailable',
                          fontSize: ScreenUtil().setSp(11),
                          color: Colors.grey[600]!,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      margin: EdgeInsets.only(bottom: ScreenUtil().setHeight(8)),
      padding: EdgeInsets.all(ScreenUtil().setSp(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _buildUserAvatar(imagePath: widget.profileImage, radius: 20),
              SizedBox(width: ScreenUtil().setWidth(10)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: widget.userName,
                      fontSize: ScreenUtil().setSp(15),
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    if (widget.date.isNotEmpty) ...[
                      SizedBox(height: ScreenUtil().setHeight(2)),
                      CustomText(
                        text: widget.date,
                        fontSize: ScreenUtil().setSp(11),
                        color: Colors.grey[600]!,
                      ),
                    ],
                  ],
                ),
              ),
              Icon(Icons.more_horiz, color: Colors.grey[700]),
            ],
          ),
          SizedBox(height: ScreenUtil().setHeight(10)),
          CustomText(
            text: widget.postContent,
            fontSize: ScreenUtil().setSp(13),
            color: Colors.black87,
          ),
          _buildPostImage(),
          SizedBox(height: ScreenUtil().setHeight(10)),
          Row(
            children: [
              Icon(
                Icons.thumb_up,
                size: ScreenUtil().setSp(14),
                color: _isLiked ? fbPrimary : Colors.grey[600],
              ),
              SizedBox(width: ScreenUtil().setWidth(6)),
              CustomText(
                text: '$_likesCount',
                fontSize: ScreenUtil().setSp(12),
                color: Colors.grey[700]!,
              ),
            ],
          ),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              InkWell(
                onTap: _toggleLike,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: ScreenUtil().setHeight(4),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _isLiked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                        size: ScreenUtil().setSp(18),
                        color: _isLiked ? fbPrimary : Colors.grey[700],
                      ),
                      SizedBox(width: ScreenUtil().setWidth(6)),
                      CustomText(
                        text: 'Like',
                        fontSize: ScreenUtil().setSp(12),
                        color: _isLiked ? fbPrimary : Colors.grey[700]!,
                        fontWeight: _isLiked
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                children: [
                  Icon(
                    Icons.chat_bubble_outline,
                    size: ScreenUtil().setSp(18),
                    color: Colors.grey[700],
                  ),
                  SizedBox(width: ScreenUtil().setWidth(6)),
                  CustomText(
                    text: 'Comment',
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey[700]!,
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(
                    Icons.share_outlined,
                    size: ScreenUtil().setSp(18),
                    color: Colors.grey[700],
                  ),
                  SizedBox(width: ScreenUtil().setWidth(6)),
                  CustomText(
                    text: 'Share',
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey[700]!,
                  ),
                ],
              ),
            ],
          ),
          const Divider(),
          SizedBox(height: ScreenUtil().setHeight(6)),
          Row(
            children: [
              _buildUserAvatar(imagePath: widget.commentAvatar, radius: 15),
              SizedBox(width: ScreenUtil().setWidth(10)),
              Expanded(
                child: Container(
                  constraints: BoxConstraints(
                    minHeight: ScreenUtil().setHeight(32),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtil().setWidth(12),
                    vertical: ScreenUtil().setHeight(7),
                  ),
                  alignment: Alignment.centerLeft,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(ScreenUtil().setSp(16)),
                  ),
                  child: CustomText(
                    text: 'Write a comment...',
                    fontSize: ScreenUtil().setSp(11),
                    color: Colors.grey[600]!,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: ScreenUtil().setHeight(14)),
          CustomText(
            text: 'View all comments',
            fontSize: ScreenUtil().setSp(12),
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ],
      ),
    );
  }
}
