import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

// The newsfeed: a list of two posts.
// TODO: Post 1 is YOUR post. Replace 'Your Name' with your own name
// and write your own post text.
// TODO: Post 2 is by a CLASSMATE you pick. Replace "Classmate's Name"
// with their name and write their post text.

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.imageAsset,
    this.avatarAsset = 'assets/images/nicole.jpg',
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final String? imageAsset;
  final String avatarAsset;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    Post(
      authorName: 'Nessy Lagudgud',
      date: 'December 3',
      text: 'Choco Butternut Munchkins.',
      likes: 100,
      avatarAsset: 'assets/images/nicole.jpg',
    ),
    Post(
      authorName: "Alex Alejandro",
      date: 'December 2',
      text: 'Listening to Olivia Rodrigo\'s latest album lately.',
      likes: 200,
      avatarAsset: 'assets/images/sen.jpg',
      imageAsset: 'assets/images/olivia.jpg',
    ),
    Post(
      authorName: 'Claryze Paggabao',
      date: 'December 1',
      text: 'Finally finished my activity!',
      likes: 42,
      avatarAsset: 'assets/images/claryze.jpg', 
    ),
    Post(
      authorName: 'Zandra M.',
      date: 'November 30',
      text: 'Cubao Expo!!',
      likes: 31,
      avatarAsset: 'assets/images/zandra.jpg',
      imageAsset: 'assets/images/cubao_expo.jpg',
    ),
    Post(
      authorName: 'Lia S.J.',
      date: 'November 29',
      text: 'Join us at AWS Legarda Creatives!',
      likes: 12,
      avatarAsset: 'assets/images/lia.jpg',
    ),
    Post(
      authorName: 'En P.',
      date: 'November 28',
      text: 'Currently in London.',
      likes: 27,
      avatarAsset: 'assets/images/en.jpg',
      imageAsset: 'assets/images/travel.jpg',
    ),
    Post(
      authorName: 'Mika Angela',
      date: 'November 27',
      text: 'Went to the pet convention, now I want ten more pets.',
      likes: 64,
      avatarAsset: 'assets/images/mika.jpg',
    ),
    Post(
      authorName: 'Analeigh S.',
      date: 'November 26',
      text: 'Early year-end dump.',
      likes: 9,
      avatarAsset: 'assets/images/analeigh.jpg',
      imageAsset: 'assets/images/year_end.jpg',
    ),
    Post(
      authorName: 'Mara I.',
      date: 'November 25',
      text: 'Tried a new recipe today.',
      likes: 36,
      avatarAsset: 'assets/images/mara.jpg',
    ),
    Post(
      authorName: 'Diane Klare',
      date: 'November 24',
      text: 'The cutest little sorcerer in the bookstore today.',
      likes: 20,
      avatarAsset: 'assets/images/diane.jpg',
      imageAsset: 'assets/images/yuji.jpg',
    ),
  ];

  void _likePost(int index) {
    setState(() {
      _posts[index].likes += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          imageAsset: post.imageAsset,
          avatarAsset: post.avatarAsset,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}
