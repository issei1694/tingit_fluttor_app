import 'package:flutter/material.dart';
import 'package:tinggit/screens/people.dart';

class CustomNavigationDrawerl extends StatelessWidget {
  const CustomNavigationDrawerl({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Material(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20.0, 40.0, 24.0, 0), // Adjusted padding
          child: Column(
            children: [
              headerWidget(),
              const SizedBox(height: 4), // Reduced space
              DrawerItem(
                name: 'Feeds',
                icon: Icons.edit_document,
                onPressed: () => onItemPressed(context, index: 0),
              ),
              DrawerItem(
                name: 'Leader Speak',
                icon: Icons.account_box_rounded,
                onPressed: () => onItemPressed(context, index: 1),
              ),
              DrawerItem(
                name: 'Company with a Heart',
                icon: Icons.favorite,
                onPressed: () => onItemPressed(context, index: 2),
              ),
              // Adjusted space
              // const Divider(thickness: 1, height: 1, color: Colors.grey), // Adjusted divider height
              DrawerItem(
                name: 'Events',
                icon: Icons.calendar_month,
                onPressed: () => onItemPressed(context, index: 4),
              ),
              const SizedBox(height: 440),
              DrawerItem(
                name: 'More',
                icon: Icons.more,
                onPressed: () => onItemPressed(context, index: 5),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void onItemPressed(BuildContext context, {required int index}) {
    Navigator.pop(context);

    switch (index) {
      case 0:
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => People()));
        break;
      default:
        Navigator.pop(context);
        break;
    }
  }

  Widget headerWidget() {
    const url = 'https://www.istockphoto.com/vector/grand-canyon-national-park-poster-with-canyon-walls-and-colorado-river-vector-gm1857065894-552298436';
    return Row(
      children: [
        // Image.asset("assets/images/logo.png"),
        // const CircleAvatar(
        //   radius: 40,
        //   backgroundImage: AssetImage("assets/images/logo.png"),
        // ),
        const SizedBox(width: 10), // Reduced space
        // Column(
        //   crossAxisAlignment: CrossAxisAlignment.start,
        //   children: const [
        //     Text(
        //       'Person name',
        //       style: TextStyle(
        //         fontSize: 14,
        //         color: Colors.black,
        //       ),
        //     ),
        //     SizedBox(height: 0), // Reduced space
        //     Text(
        //       'person@email.com',
        //       style: TextStyle(
        //         fontSize: 14,
        //         color: Colors.black,
        //       ),
        //     ),
        //   ],
        // ),
      ],
    );
  }
}

class DrawerItem extends StatelessWidget {
  final String name;
  final IconData icon;
  final VoidCallback onPressed;

  const DrawerItem({
    super.key,
    required this.name,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.black),
      title: Text(
        name,
        style: const TextStyle(
          fontSize: 17,
          color: Colors.black,
        ),
      ),
      onTap: onPressed,
    );
  }
}
