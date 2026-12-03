# lagudgud_mobprog

## Lab 1A Boilerplate: File Structuring | Design Pattern

Starter code for Laboratory Activity 1A. Copy these files into your Flutter project (folder `surname_mobprog`), replacing `surname` with your own surname.

## Files

- `pubspec.yaml` - project name, flutter_screenutil 5.9.3, provider 6.1.5.
- `lib/main.dart` - app entry: ScreenUtilInit (360x690), MaterialApp, routes `/home` and `/newsfeed`.
- `lib/constants.dart` - colors used in many places (Facebook blue).
- `lib/screens/home_screen.dart` - "facebook" app bar, bottom navigation (Home, Notifications).
- `lib/screens/newsfeed_screen.dart` - the list of two posts, and the `Post` model.
- `lib/widgets/custom_text.dart` - reusable text widget (DRY).
- `lib/widgets/newsfeed_card.dart` - one post card: avatar, name, date, post text, optional image, like/comment/share, "Write a comment...".

## Your TODOs

1. In `pubspec.yaml`, replace `surname` with your own surname.
2. In `newsfeed_screen.dart`, Post 1 is YOUR post: replace 'Your Name' with your own name and write your own post text. Post 2 is by a CLASSMATE you pick: replace "Classmate's Name" with their name.
3. An image file named `post_image.png` is already in `assets/images/` (a placeholder). Replace it with your own image, or change the `imageAsset` path to your own image. If the file is missing, the card shows a grey placeholder instead of crashing. Fonts are optional: the font lines in `pubspec.yaml` are commented out. Add your font files to `assets/fonts/` and uncomment them to use them.
4. Do the three enhancements (image widget, avatar, widget-based like/comment buttons). Each one is marked with a TODO in the code.

## Run it

```bash
flutter pub get
flutter run
```

## Lab Activity 1: Discussion

I integrated the image in `newsfeed_card.dart` using Flutter's `Image.asset` widget and made it dynamic by checking whether an image path is provided; if the image file is missing, the card displays a grey placeholder instead of crashing.

## Lab Activity 2: Discussion

I stored the posts and the notifications as lists of data and displayed them with ListView. The `newsfeed_screen.dart` file uses `ListView.builder`, and the `notification_screen.dart` file uses `ListView.separated`, which adds a divider between rows. Each list builds one reusable widget per item. This avoided repeating code, kept the screens scrollable, and made it easy to add more items, since a new post or notification only requires a new entry in the list. The app now has 10 posts and 20 notifications.

## Enhancements

1. **Enhancement 1: Create a dynamic post with these considerations:**
   - Assigning number of values.
   - Assigning date in every post.
   - Whether a post has a placeholder or none.

   Each post has its own date and number of likes. An image is displayed only when the post has one.

2. **Enhancement 2: Create a dynamic AppBar Title.**

   The titles are kept in a list in the same order as the navigation items. The AppBar shows the title that matches the selected tab.

3. **Enhancement 3: Add more BottomNavigationBarItem.**

   I added Friends and Profile to the bottom navigation bar, each with its own title and page.

4. **Enhancement 4: Change the App name into your own social media application name.**

   I changed the application name to Maeowww in the AppBar, in `main.dart`, and in the Android configuration file.

5. **Enhancement 5: Change the color palette based on your preference. Update your color palette on the `constants.dart` file.**

   I updated the values in `constants.dart` to a palette of Navy, Mauve, Pearl, and Cacao. The existing names were kept, so the screens updated automatically.

### Challenges and solutions

At first, I was confused about where to place the changes among the different files. I solved this by working on one file at a time and matching each change to its purpose: the widgets for individual items, the screens for the lists, `home_screen.dart` for the title and navigation, and `constants.dart` for the colors.

Another challenge was that some changes did not appear in the app at first. I resolved this quickly by stopping the app completely and running it again with `flutter run`, after which the changes appeared correctly.

## Submit

Follow the Requirements for Submission in the activity file: the discussion answer in README.md, screenshots before and after the enhancement, and the link to your GitHub project repository.