import '../widgets/notification.dart' as notif;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<(String, String, String)> notifications = const [
    ('Claryze Paggabao', 'Dec 1', 'Liked your post.'),
    ('Alex Alejandro', 'Dec 1', 'Commented on your post.'),
    ('Lisa Manobal', 'Dec 1', 'Sent you a friend request.'),
    ('Jennie Kim', 'Nov 30', 'Shared your post.'),
    ('Park Rose', 'Nov 30', 'Mentioned you in a comment.'),
    ('Zandra M.', 'Nov 30', 'Reacted to your story.'),
    ('Lia S.J.', 'Nov 29', 'Posted a new photo.'),
    ('Mika Angela', 'Nov 29', 'Invited you to a group.'),
    ('Diane Klare', 'Nov 29', 'Replied to your comment.'),
    ('Mara I.', 'Nov 28', 'Started following you.'),
    ('En P.', 'Nov 28', 'Tagged you in a post.'),
    ('France S.', 'Nov 28', 'Invited you to follow LLOUD.'),
    ('Analeigh S.', 'Nov 27', 'Reacted to a reel you shared.'),
    ('Trixia P.', 'Nov 27', 'Liked your comment.'),
    ('Manel M.', 'Nov 27', 'Reacted to your comment: Nice!'),
    ('Carmela G.', 'Nov 26', 'Shared a memory with you.'),
    ('Mika D.', 'Nov 26', 'Accepted your friend request.'),
    ('Marjana M.', 'Nov 25', 'Went live.'),
    ('Janelle G.', 'Nov 25', 'Poked you.'),
    ('Marfina M.', 'Nov 24', 'Added a new story.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final (name, post, description) = notifications[index];
          return notif.Notification(
            name: name,
            post: post,
            description: description,
          );
        },
      ),
    );
  }
}
