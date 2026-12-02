import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:obcena_mobprog/constants.dart';
import 'package:obcena_mobprog/widgets/custom_info.dart';

class NotificationItemData {
  final String name;
  final String post;
  final String description;
  final String timeAgo;
  final String? avatarImage;
  final IconData icon;
  final Color iconColor;

  const NotificationItemData({
    required this.name,
    required this.post,
    required this.description,
    required this.timeAgo,
    this.avatarImage,
    this.icon = Icons.notifications,
    this.iconColor = fbPrimary,
  });
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  static const List<NotificationItemData> _notifications = [
    NotificationItemData(
      name: 'Steve Rogers',
      post: 'Avengers Assemble Update',
      description: 'Liked your post and left a comment.',
      timeAgo: '2 mins ago',
      avatarImage: 'assets/images/Steve.jpg',
      icon: Icons.thumb_up,
      iconColor: Colors.blue,
    ),
    NotificationItemData(
      name: 'Tony Stark',
      post: 'Mark LXXXV Diagnostics',
      description: 'Mentioned you in a status update.',
      timeAgo: '12 mins ago',
      avatarImage: 'assets/images/Profile_-_Iron_Man.webp',
      icon: Icons.alternate_email,
      iconColor: Colors.deepPurple,
    ),
    NotificationItemData(
      name: 'Natasha Romanoff',
      post: 'Mission Debrief',
      description: 'Shared your post to their timeline.',
      timeAgo: '25 mins ago',
      avatarImage: 'assets/images/nat.png',
      icon: Icons.share,
      iconColor: Colors.teal,
    ),
    NotificationItemData(
      name: 'Bruce Banner',
      post: 'Lab Gamma Notes',
      description: 'Reacted to your photo.',
      timeAgo: '40 mins ago',
      avatarImage: 'assets/images/hulk.png',
      icon: Icons.favorite,
      iconColor: Colors.redAccent,
    ),
    NotificationItemData(
      name: 'Thor Odinson',
      post: 'New Asgard Feast',
      description: 'Commented: "Another! Bring me another!"',
      timeAgo: '1 hour ago',
      avatarImage: 'assets/images/thor.png',
      icon: Icons.chat_bubble,
      iconColor: Colors.green,
    ),
    NotificationItemData(
      name: 'Clint Barton',
      post: 'Archery Practice',
      description: 'Liked your post.',
      timeAgo: '1 hour ago',
      icon: Icons.thumb_up,
      iconColor: Colors.blue,
    ),
    NotificationItemData(
      name: 'Peter Parker',
      post: 'Queens Tech Club',
      description: 'Replied to your comment.',
      timeAgo: '2 hours ago',
      avatarImage: 'assets/images/parker.png',
      icon: Icons.reply,
      iconColor: Colors.indigo,
    ),
    NotificationItemData(
      name: 'Wanda Maximoff',
      post: 'Evening Thoughts',
      description: 'Liked your post.',
      timeAgo: '2 hours ago',
      avatarImage: 'assets/images/wanda.png',
      icon: Icons.favorite,
      iconColor: Colors.redAccent,
    ),
    NotificationItemData(
      name: 'Sam Wilson',
      post: 'Flight Patrol Log',
      description: 'Tagged you in a post.',
      timeAgo: '3 hours ago',
      avatarImage: 'assets/images/wil.png',
      icon: Icons.local_offer,
      iconColor: Colors.orange,
    ),
    NotificationItemData(
      name: 'Bucky Barnes',
      post: 'Morning Run',
      description: 'Reacted to your update.',
      timeAgo: '4 hours ago',
      icon: Icons.thumb_up,
      iconColor: Colors.blue,
    ),
    NotificationItemData(
      name: 'Stephen Strange',
      post: 'Sanctum Reading List',
      description: 'Commented on your post.',
      timeAgo: '5 hours ago',
      icon: Icons.chat_bubble,
      iconColor: Colors.green,
    ),
    NotificationItemData(
      name: 'Carol Danvers',
      post: 'Deep Space Signal',
      description: 'Liked your photo.',
      timeAgo: '6 hours ago',
      icon: Icons.photo_library,
      iconColor: Colors.pink,
    ),
    NotificationItemData(
      name: 'T’Challa',
      post: 'Wakanda Design Group',
      description: 'Shared your post.',
      timeAgo: '7 hours ago',
      icon: Icons.share,
      iconColor: Colors.teal,
    ),
    NotificationItemData(
      name: 'Shuri',
      post: 'Vibranium Prototype',
      description: 'Liked your post.',
      timeAgo: '8 hours ago',
      avatarImage: 'assets/images/shuri.png',
      icon: Icons.thumb_up,
      iconColor: Colors.blue,
    ),
    NotificationItemData(
      name: 'Scott Lang',
      post: 'Podcast Episode 14',
      description: 'Commented: "Okay, hear me out..."',
      timeAgo: '9 hours ago',
      avatarImage: 'assets/images/lang.png',
      icon: Icons.chat_bubble,
      iconColor: Colors.green,
    ),
    NotificationItemData(
      name: 'Hope van Dyne',
      post: 'Pym Lab Update',
      description: 'Reacted to your post.',
      timeAgo: '10 hours ago',
      icon: Icons.favorite,
      iconColor: Colors.redAccent,
    ),
    NotificationItemData(
      name: 'Rocket Raccoon',
      post: 'Upgrade Blueprints',
      description: 'Liked your post.',
      timeAgo: '12 hours ago',
      icon: Icons.thumb_up,
      iconColor: Colors.blue,
    ),
    NotificationItemData(
      name: 'Groot',
      post: 'Daily Check-in',
      description: 'Commented: "I am Groot."',
      timeAgo: '14 hours ago',
      icon: Icons.chat_bubble,
      iconColor: Colors.green,
    ),
    NotificationItemData(
      name: 'Maria Hill',
      post: 'Schedule Reminder',
      description: 'Sent you a notification.',
      timeAgo: '1 day ago',
      icon: Icons.notifications_active,
      iconColor: Colors.amber,
    ),
    NotificationItemData(
      name: 'Nick Fury',
      post: 'Page 2 of 2',
      description: 'Marked your activity as reviewed.',
      timeAgo: '2 days ago',
      icon: Icons.verified,
      iconColor: fbPrimary,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return CustomInfo(
            name: item.name,
            post: 'Post: ${item.post}',
            description: item.description,
            timeAgo: item.timeAgo,
            avatarImage: item.avatarImage,
            icon: item.icon,
            iconColor: item.iconColor,
          );
        },
      ),
    );
  }
}