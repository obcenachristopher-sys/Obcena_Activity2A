import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:obcena_mobprog/constants.dart';
import 'package:obcena_mobprog/widgets/custom_button.dart';
import 'package:obcena_mobprog/widgets/custom_info.dart';
import 'package:obcena_mobprog/widgets/custom_text.dart';
import 'package:obcena_mobprog/widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: ScreenUtil().setHeight(260),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: ScreenUtil().setHeight(160),
                    width: double.infinity,
                    color: Colors.grey[300],
                    child: Image.asset(
                      'assets/images/Cover.jpg',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          Container(color: Colors.grey[300]),
                    ),
                  ),
                  Positioned(
                    left: ScreenUtil().setWidth(16),
                    top: ScreenUtil().setHeight(112),
                    child: CircleAvatar(
                      radius: ScreenUtil().setSp(48),
                      backgroundColor: Colors.white,
                      child: CircleAvatar(
                        radius: ScreenUtil().setSp(45),
                        backgroundColor: fbLightPrimary,
                        backgroundImage: const AssetImage(
                          'assets/images/CAL.jpg',
                        ),
                        onBackgroundImageError: (_, __) {},
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(8)),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(16),
              ),
              child: CustomText(
                text: 'Christopher Andrew L. Obcena',
                fontSize: ScreenUtil().setSp(20),
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(6)),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(16),
              ),
              child: Row(
                children: [
                  CustomText(
                    text: '1.2K Followers',
                    fontSize: ScreenUtil().setSp(13),
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  CustomText(
                    text: '•',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.grey[600]!,
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  CustomText(
                    text: '240 Following',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.grey[700]!,
                  ),
                ],
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(12)),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(16),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: CustomButton(buttonName: 'Follow', onPressed: () {}),
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      child: CustomText(
                        text: 'Message',
                        fontSize: ScreenUtil().setSp(13),
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(14)),
            const Divider(height: 1),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildTabButton(index: 0, label: 'Posts'),
                _buildTabButton(index: 1, label: 'About'),
                _buildTabButton(index: 2, label: 'Photos'),
              ],
            ),
            const Divider(height: 1),
            _buildTabContent(),
          ],
        ),
      ),
    );
  }

  Widget _buildTabButton({required int index, required String label}) {
    final bool isSelected = _selectedTabIndex == index;
    return InkWell(
      onTap: () {
        setState(() {
          _selectedTabIndex = index;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: ScreenUtil().setWidth(12),
          vertical: ScreenUtil().setHeight(12),
        ),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? fbPrimary : Colors.transparent,
              width: 2.5,
            ),
          ),
        ),
        child: CustomText(
          text: label,
          fontSize: ScreenUtil().setSp(14),
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? fbPrimary : Colors.grey[700]!,
        ),
      ),
    );
  }

  Widget _buildTabContent() {
    if (_selectedTabIndex == 1) {
      return Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(16)),
        child: CustomInfo(
          name: 'Christopher Andrew L. Obcena',
          post: 'BSIT-MWA',
          description: 'Mobile and Web Application development student.',
          timeAgo: 'Joined 2024',
          avatarImage: 'assets/images/CAL.jpg',
        ),
      );
    }

    if (_selectedTabIndex == 2) {
      return Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(16)),
        child: GridView.count(
          crossAxisCount: 3,
          crossAxisSpacing: ScreenUtil().setWidth(8),
          mainAxisSpacing: ScreenUtil().setHeight(8),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            Image.asset(
              'assets/images/Steve.jpg',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  Container(color: Colors.grey[300]),
            ),
            Image.asset(
              'assets/images/Profile - CAL.jpg',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  Container(color: Colors.grey[300]),
            ),
            Image.asset(
              'assets/images/nat.png',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  Container(color: Colors.grey[300]),
            ),
          ],
        ),
      );
    }

    return PostCard(
      userName: 'Christopher Andrew L. Obcena',
      profileImage: 'assets/images/CAL.jpg',
      commentAvatar: 'assets/images/CAL.jpg',
      postContent:
          'Enhancing a responsive Flutter screens for Lab Activity 3A.',
      date: 'Today at 8:20 AM',
      numOfLikes: 24,
      postImage: 'assets/images/US.jpg',
    );
  }
}