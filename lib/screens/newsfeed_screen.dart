import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:obcena_mobprog/widgets/post_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> posts = [
      {
        'userName': 'Steve Rogers',
        'profileImage': 'assets/images/Steve.jpg',
        'commentAvatar': 'assets/images/Steve.jpg',
        'postContent': 'I can do this all day! #AvengersAssemble',
        'date': '2 hours ago',
        'numOfLikes': 10,
        'postImage': 'assets/images/Steve.jpg',
      },
      {
        'userName': 'Tony Stark',
        'profileImage': 'assets/images/Profile_-_Iron_Man.webp',
        'commentAvatar': 'assets/images/Steve.jpg',
        'postContent': 'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist',
        'date': 'December 1, 2023',
        'numOfLikes': 3000,
        'postImage': 'assets/images/Profile_-_Iron_Man.webp',
      },
      {
        'userName': 'Natasha Romanoff',
        'profileImage': 'assets/images/nat.png',
        'commentAvatar': 'assets/images/nat.png',
        'postContent': 'Wrapped up training early today. Stay sharp everyone.',
        'date': 'November 24, 2026',
        'numOfLikes': 245,
        'postImage': 'assets/images/nat.png',
      },
      {
        'userName': 'Bruce Banner',
        'profileImage': 'assets/images/hulk.png',
        'commentAvatar': 'assets/images/hulk.png',
        'postContent': 'Double-checked the calculations twice—everything looks stable.',
        'date': 'November 23, 2026',
        'numOfLikes': 189,
        'postImage': 'assets/images/hulk.png',
      },
      {
        'userName': 'Thor Odinson',
        'profileImage': 'assets/images/thor.png',
        'commentAvatar': 'assets/images/thor.png',
        'postContent': 'Nothing beats a hearty meal after a long week!',
        'date': 'November 22, 2026',
        'numOfLikes': 512,
        'postImage': 'assets/images/thor.png',
      },
      {
        'userName': 'Peter Parker',
        'profileImage': 'assets/images/parker.png',
        'commentAvatar': 'assets/images/parker.png',
        'postContent': 'Testing out list widgets and responsive layouts in Flutter.',
        'date': 'November 21, 2026',
        'numOfLikes': 96,
        'postImage': 'assets/images/parker.png',
      },
      {
        'userName': 'Sam Wilson',
        'profileImage': 'assets/images/wil.png',
        'commentAvatar': 'assets/images/wil.png',
        'postContent': 'Smooth flight conditions over the city this morning.',
        'date': 'November 20, 2026',
        'numOfLikes': 320,
        'postImage': 'assets/images/wil.png',
      },
      {
        'userName': 'Wanda Maximoff',
        'profileImage': 'assets/images/wanda.png',
        'commentAvatar': 'assets/images/wanda.png',
        'postContent': 'Taking a quiet break to read and recharge.',
        'date': 'November 19, 2026',
        'numOfLikes': 418,
        'postImage': 'assets/images/wanda.png',
      },
      {
        'userName': 'Scott Lang',
        'profileImage': 'assets/images/lang.png',
        'commentAvatar': 'assets/images/lang.png',
        'postContent': 'Remember to save your files and take stretch breaks!',
        'date': 'November 18, 2026',
        'numOfLikes': 154,
        'postImage': 'assets/images/lang.png',
      },
      {
        'userName': 'Shuri',
        'profileImage': 'assets/images/shuri.png',
        'commentAvatar': 'assets/images/shuri.png',
        'postContent': 'Cleaned up the UI spacing and added dynamic titles.',
        'date': 'November 17, 2026',
        'numOfLikes': 670,
        'postImage': 'assets/images/shuri.png',
      },
    ];

    return Container(
      color: Colors.grey[200],
      width: ScreenUtil().screenWidth,
      child: ListView.builder(
        itemCount: posts.length,
        itemBuilder: (context, index) {
          final post = posts[index];
          return PostCard(
            userName: post['userName'] as String,
            profileImage: post['profileImage'] as String?,
            commentAvatar: post['commentAvatar'] as String?,
            postContent: post['postContent'] as String,
            date: post['date'] as String,
            numOfLikes: post['numOfLikes'] as int,
            postImage: post['postImage'] as String?,
          );
        },
      ),
    );
  }
}