import 'package:flutter/material.dart';
import 'widgets.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onLogout;
  const HomeScreen({super.key, required this.onLogout});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedTab = 0;
  bool liked = false;
  bool saved = false;
  final List<String> posts = [];
  final List<String> comments = [];
  String? myStory;

  final tabIcons = [
    Icons.home,
    Icons.ondemand_video_outlined,
    Icons.groups_outlined,
    Icons.notifications_none,
    Icons.menu,
  ];
  final tabNames = ['Home', 'Videos', 'Groups', 'Notifications', 'Menu'];
  final storyImages = [
    'assets/portrait.jpg',
    'assets/city.jpg',
    'assets/mountains.jpg',
    'assets/coast.jpg',
    'assets/portrait2.jpg',
  ];
  final storyNames = ['Mona', 'City nights', 'Omar', 'Coast trip', 'Sara'];

  void openComposer() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Create post'),
        content: TextField(
          controller: controller,
          maxLines: 4,
          decoration: const InputDecoration(hintText: "What's on your mind?"),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final text = controller.text.trim();
              if (text.isEmpty) return;
              setState(() => posts.insert(0, text));
              Navigator.pop(context);
            },
            child: const Text('Post'),
          ),
        ],
      ),
    ).then((_) => controller.dispose());
  }

  void openStory(int index) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        clipBehavior: Clip.antiAlias,
        child: AspectRatio(
          aspectRatio: 0.58,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(storyImages[index], fit: BoxFit.cover),
              Positioned(
                top: 12,
                left: 12,
                right: 8,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        storyNames[index],
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void createStory() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Create story'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'Write a story'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (controller.text.trim().isEmpty) return;
              setState(() => myStory = controller.text.trim());
              Navigator.pop(context);
            },
            child: const Text('Share'),
          ),
        ],
      ),
    ).then((_) => controller.dispose());
  }

  void addComment() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Comments'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final comment in comments)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(comment),
              ),
            TextField(
              controller: controller,
              decoration: const InputDecoration(hintText: 'Write a comment'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          FilledButton(
            onPressed: () {
              if (controller.text.trim().isEmpty) return;
              setState(() => comments.add(controller.text.trim()));
              Navigator.pop(context);
            },
            child: const Text('Send'),
          ),
        ],
      ),
    ).then((_) => controller.dispose());
  }

  Widget avatar({double radius = 20}) {
    return CircleAvatar(
      radius: radius,
      backgroundImage: const AssetImage('assets/portrait2.jpg'),
    );
  }

  Widget header() {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'facebook',
                    style: TextStyle(
                      color: facebookBlue,
                      fontSize: 32,
                      letterSpacing: -1.8,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () =>
                      showSearch(context: context, delegate: DemoSearch()),
                  icon: const Icon(Icons.search),
                ),
                IconButton(
                  onPressed: () => setState(() => selectedTab = 3),
                  icon: const Icon(Icons.chat_bubble_outline),
                ),
              ],
            ),
          ),
          Row(
            children: [
              for (int i = 0; i < tabIcons.length; i++)
                Expanded(
                  child: InkWell(
                    onTap: () => setState(() => selectedTab = i),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Icon(
                            tabIcons[i],
                            color: selectedTab == i
                                ? facebookBlue
                                : Colors.blueGrey,
                            size: 27,
                          ),
                        ),
                        Container(
                          height: 3,
                          color: selectedTab == i
                              ? facebookBlue
                              : Colors.transparent,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget composer() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          avatar(),
          const SizedBox(width: 10),
          Expanded(
            child: InkWell(
              onTap: openComposer,
              borderRadius: BorderRadius.circular(25),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const Text(
                  "What's on your mind?",
                  style: TextStyle(color: Colors.black54, fontSize: 16),
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: openComposer,
            icon: const Icon(
              Icons.photo_library,
              color: Colors.green,
              size: 29,
            ),
          ),
        ],
      ),
    );
  }

  Widget stories() {
    return Container(
      color: Colors.white,
      height: 210,
      padding: const EdgeInsets.only(bottom: 10),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        children: [
          InkWell(
            onTap: createStory,
            child: Container(
              width: 105,
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(11),
                      ),
                      child: Image.asset(
                        'assets/portrait2.jpg',
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const CircleAvatar(
                    radius: 16,
                    backgroundColor: facebookBlue,
                    child: Icon(Icons.add, color: Colors.white),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 5),
                    child: Text(
                      'Create story',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (myStory != null)
            Container(
              width: 105,
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.all(10),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: facebookBlue,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                myStory!,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          for (int i = 0; i < storyImages.length; i++)
            InkWell(
              onTap: () => openStory(i),
              child: Container(
                width: 105,
                margin: const EdgeInsets.only(right: 8),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(storyImages[i], fit: BoxFit.cover),
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Colors.transparent, Colors.black54],
                          ),
                        ),
                      ),
                      Positioned(
                        top: 9,
                        left: 9,
                        child: CircleAvatar(
                          radius: 17,
                          backgroundColor: facebookBlue,
                          child: CircleAvatar(
                            radius: 14,
                            backgroundImage: AssetImage(storyImages[i]),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 9,
                        left: 8,
                        right: 5,
                        child: Text(
                          storyNames[i],
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget feedPost(String name, String text, bool route) {
    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                route
                    ? const CircleAvatar(
                        backgroundColor: Color(0xff163a77),
                        child: Text('R', style: TextStyle(color: Colors.white)),
                      )
                    : avatar(),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const Text(
                        'Just now · 🌐',
                        style: TextStyle(color: Colors.black54, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => setState(() => saved = !saved),
                  icon: Icon(saved ? Icons.bookmark : Icons.more_horiz),
                  tooltip: saved ? 'Saved' : 'Save post',
                ),
              ],
            ),
          ),
          if (text.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: Text(text),
            ),
          if (route)
            Container(
              height: 190,
              width: double.infinity,
              color: Colors.white,
              alignment: Alignment.center,
              child: const RouteArt(),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Text(
              liked ? '👍  1' : 'Be the first to like this',
              style: const TextStyle(color: Colors.black54, fontSize: 12),
            ),
          ),
          const Divider(height: 1),
          Row(
            children: [
              Expanded(
                child: TextButton.icon(
                  onPressed: () => setState(() => liked = !liked),
                  icon: Icon(liked ? Icons.thumb_up : Icons.thumb_up_outlined),
                  label: const Text('Like'),
                ),
              ),
              Expanded(
                child: TextButton.icon(
                  onPressed: addComment,
                  icon: const Icon(Icons.chat_bubble_outline),
                  label: const Text('Comment'),
                ),
              ),
              Expanded(
                child: TextButton.icon(
                  onPressed: () => setState(() => saved = !saved),
                  icon: Icon(saved ? Icons.bookmark : Icons.bookmark_border),
                  label: Text(saved ? 'Saved' : 'Save'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget otherTab() {
    if (selectedTab == 4) {
      return ListTile(
        leading: avatar(),
        title: const Text('Demo profile'),
        trailing: TextButton(
          onPressed: widget.onLogout,
          child: const Text('Log out'),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          Icon(tabIcons[selectedTab], size: 48, color: facebookBlue),
          const SizedBox(height: 12),
          Text(
            tabNames[selectedTab],
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text('Nothing here yet in this demo.'),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffe9ebee),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              children: [
                header(),
                Expanded(
                  child: selectedTab == 0
                      ? ListView(
                          children: [
                            composer(),
                            const SizedBox(height: 8),
                            stories(),
                            const SizedBox(height: 8),
                            for (final post in posts) ...[
                              feedPost('You', post, false),
                              const SizedBox(height: 8),
                            ],
                            feedPost('Route', '', true),
                          ],
                        )
                      : Container(color: Colors.white, child: otherTab()),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class RouteArt extends StatelessWidget {
  const RouteArt({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 230,
      height: 110,
      child: CustomPaint(
        painter: RoutePainter(),
        child: const Center(
          child: Text(
            'Route',
            style: TextStyle(
              fontSize: 54,
              fontWeight: FontWeight.w300,
              letterSpacing: -4,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}

class RoutePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;
    paint.color = Colors.red.shade800;
    final red = Path()
      ..moveTo(12, 85)
      ..lineTo(12, 24)
      ..lineTo(28, 24)
      ..quadraticBezierTo(54, 24, 48, 44)
      ..quadraticBezierTo(42, 57, 15, 57)
      ..lineTo(58, 87)
      ..quadraticBezierTo(75, 100, 85, 72);
    canvas.drawPath(red, paint);
    paint.color = Colors.green.shade800;
    final green = Path()
      ..moveTo(66, 79)
      ..quadraticBezierTo(76, 105, 91, 76)
      ..quadraticBezierTo(105, 103, 122, 77)
      ..quadraticBezierTo(140, 104, 157, 77)
      ..quadraticBezierTo(178, 98, 195, 75)
      ..quadraticBezierTo(210, 94, 220, 71);
    canvas.drawPath(green, paint);
  }

  @override
  bool shouldRepaint(covariant RoutePainter oldDelegate) => false;
}

class DemoSearch extends SearchDelegate<String> {
  @override
  List<Widget> buildActions(BuildContext context) => [
    IconButton(onPressed: () => query = '', icon: const Icon(Icons.clear)),
  ];

  @override
  Widget buildLeading(BuildContext context) => IconButton(
    onPressed: () => close(context, ''),
    icon: const Icon(Icons.arrow_back),
  );

  @override
  Widget buildResults(BuildContext context) => Center(
    child: Text(query.isEmpty ? 'Enter a name' : 'No results for "$query"'),
  );

  @override
  Widget buildSuggestions(BuildContext context) => buildResults(context);
}
