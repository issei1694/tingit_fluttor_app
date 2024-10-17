import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:http/http.dart' as http; // Import the HTTP package
import 'package:tinggit/screens/FindAssociates.dart';
import 'package:tinggit/screens/Accolades.dart';
import 'package:tinggit/screens/AssociateSpotlight.dart';
import 'package:tinggit/screens/Awards.dart';
import 'package:tinggit/screens/Important_Links.dart';

import 'package:tinggit/screens/Internal_job_page.dart';
import 'package:tinggit/screens/New_Joiners.dart';
import 'package:tinggit/screens/Promotions.dart';
import 'package:tinggit/screens/Stories.dart';
import 'package:tinggit/screens/SupervisorCard.dart';
import 'package:tinggit/screens/Wedding.dart';
import 'package:tinggit/screens/Work%20Anniversary.dart';
import 'package:tinggit/screens/WorkAnnouncement.dart';
import 'package:tinggit/screens/birth_announcements.dart';
import 'package:tinggit/screens/jobreffrals.dart';

import 'custom_navigation_drawer_l.dart';
import '../models/model.dart' as custom_model;
import 'navigation_drawer.dart';

class SamplePost extends StatelessWidget {
  final ImageProvider profileImage;
  final String username;
  final ImageProvider postImage;
  final String caption;

  // Item lists for grid sections
  final List<String> items1 = [
    'Job Referral',
    'Find Associates',
    'Organization Tree',
    'Contact Directory',
    'Internal Jobs',
    'Important Links',
  ];

  final List<String> items2 = [
    'Associate Spotlight',
    'Stories',
    'Announcements',
    'New Joiners',
  ];

  final List<String> items3 = [
    'Awards',
    'Accolades',
    'Promotions',
  ];

  final List<String> items4 = [
    'Birth Announcements',
    'Birthday',
    'Work Anniversary',
    'Wedding',
  ];

  // Corresponding icons for the items
  final List<IconData> icons1 = [
    Icons.work,
    Icons.group,
    Icons.work,
    Icons.quick_contacts_dialer,
    Icons.link,
    Icons.info,
  ];

  final List<IconData> icons2 = [
    Icons.star,
    Icons.book,
    Icons.announcement,
    Icons.group_add,
  ];

  final List<IconData> icons3 = [
    Icons.thumb_up,
    Icons.thumb_up,
    Icons.celebration,
  ];

  final List<IconData> icons4 = [
    Icons.cake,
    Icons.card_giftcard,
    Icons.calendar_today,
    Icons.family_restroom,

  ];

  SamplePost({
    super.key,
    required this.profileImage,
    required this.username,
    required this.postImage,
    required this.caption,
  });

  // Function to build a grid of items with icons
  Widget buildGrid(List<String> items, List<IconData> icons) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        color: Colors.grey[200],
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16.0,
            mainAxisSpacing: 16.0,
            childAspectRatio: 1.0,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                // Navigate based on item tapped
                switch (items[index]) {
                  case 'Job Referral':
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const JobReferral(),
                      ),
                    );
                    break;
                  case 'Birth Announcements':
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BirthAnnouncementsPage(),
                      ),
                    );
                    break;
                  case 'Internal Jobs':
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>  const JobPage(),
                      ),
                    );
                    break;
                  case 'Contact Directory':
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const SupervisorCardPage(),
                      ),
                    );
                    break;
                  case 'Important Links':
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ImportantLinksPage(),
                      ),
                    );
                    break;
                  case 'Awards':
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Awards(),
                      ),
                    );
                    break;
                  case 'Promotions':
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Promotions(),
                      ),
                    );
                    break;
                  case 'Accolades':
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Accolades (),
                      ),
                    );
                    break;
                  case 'Announcements':
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Workannouncement(),
                      ),
                    );
                    break;
                  case 'Wedding':
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Wedding(),
                      ),
                    );
                    break;
                   case 'Find Associates':
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const FindAssociates(),
                      ),
                    );
                    break;
                  case 'Associate Spotlight':
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AssociateSpotlight(),
                      ),
                    );
                    break;
                  case 'Stories':
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Stories(),
                      ),
                    );
                    break;
                  case 'New Joiners':
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const NewJoiners(),
                      ),
                    );
                    break;
                  case 'Work Anniversary':
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const WorkAnniversary(),
                      ),
                    );
                    break;
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      spreadRadius: 3,
                      blurRadius: 5,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        icons[index],
                        size: 40,
                        color: Colors.blue,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        items[index],
                        style: const TextStyle(color: Colors.black),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        const Text(
          'Productivity',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        buildGrid(items1, icons1),
        const SizedBox(height: 20),
        const Text(
          'Our People',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        buildGrid(items2, icons2),
        const SizedBox(height: 20),
        const Text(
          'Records and Recognition',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        buildGrid(items3, icons3),
        const SizedBox(height: 20),
        const Text(
          'Celebrations',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        buildGrid(items4, icons4),
      ],
    );
  }
}

class Morepage extends StatefulWidget {
  const Morepage({super.key});

  @override
  State<Morepage> createState() => _MorepageState();
}

class _MorepageState extends State<Morepage> {
  List<custom_model.SamplePosts> samplePosts = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  final List<Map<String, String>> _posts = [
    {
      'profileImage': 'assets/images/avatar1.png',
      'username': 'Vikram Thakur',
      'postImage': 'assets/images/post1.webp',
      'caption': 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
      'heading': 'Heading 1',
    },
  ];

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.white,
    ));

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white30,
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Image.asset(
                "assets/images/logo.png",
                width: 200,
                height: 200,
              ),
            ),
            const SizedBox(height: 40,)
          ],
        ),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
        actions: [
          Builder(
            builder: (context) => GestureDetector(
              onTap: () {
                Scaffold.of(context).openEndDrawer(); // Opens the end drawer
              },
              child: const Padding(
                padding: EdgeInsets.only(right: 16.0),
                child: CircleAvatar(
                  backgroundImage: AssetImage("assets/images/avatar1.png"),
                ),
              ),
            ),
          ),
        ],
      ),
      drawer: const CustomNavigationDrawerl(),
      endDrawer: const CustomNavigationDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 20,),
            const Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.0),
                child: Text(
                  "More",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _posts.length,
                itemBuilder: (context, index) {
                  final post = _posts[index];
                  return SamplePost(
                    profileImage: post['profileImage']!.startsWith('http')
                        ? NetworkImage(post['profileImage']!)
                        : AssetImage(post['profileImage']!) as ImageProvider,
                    username: post['username']!,
                    postImage: post['postImage']!.startsWith('http')
                        ? NetworkImage(post['postImage']!)
                        : AssetImage(post['postImage']!) as ImageProvider,
                    caption: post['caption']!,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> fetchData() async {
    final url = Uri.parse('https://gatewayapi.eela.tech/api/v1/posts?userId=43&app=1234560');

    // Set up the headers including the Bearer token
    final headers = {
      'Authorization': 'Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiI5IiwianRpIjoiZjY5ZmNjY2Y0MzY3YmMxYzBjNzUxY2ZmNjM2OTI2MzQxNmZkN2RjMDI3M2I1MGY0MGZlMTU5YzE0MzAxNzUzNzA0MDBmNDEzOTg0NTUwMTEiLCJpYXQiOjE3MTQwNDA0NDUuNTE0NjQyLCJuYmYiOjE3MTQwNDA0NDUuNTE0NjQ1LCJleHAiOjE3NDU1NzY0NDUuNTA5MDg4LCJzdWIiOiIyMDQiLCJzY29wZXMiOltdfQ.FuLXdKfwaz99eLmU9k5GGPWNs2Ml4CkmeOU-zEAoqH-dGZE9PYbgIQOi0OegdUXV_H2rOoHT9MJv9Y860FP5Wam2dkhbTbx-K_J_th8I8y7Vk2boDezgde-wxhE3VUD90y7YHu7yLJUMpRlLJqqkSzwy-IP8RpXjPGFbHDzByJTKErvNuyQOfQg7YLmFyL6gTbM6IdNPJmnu6874dmHBKlhbyUAiK8XQ4ut78S1ddy4CvNAXi_X23mON6piBX54KZYEvCLSLediEWGWC0dwACVyVpcgAXTBBqjdg269-XvKreIKmTSshTrCNUAZtK93kK6DF4DRwbCC8O8UoyhkYYay58VM-iE4F5Ll7U_PnIhvD0XK-jRgu0N67Nadb_YV3h7IGGfd8X2C7qOlvoUwUNEqLnKPIesE-CKX3aM4J8Lz7T_eq_PzzJeNRrhzzvQXFQIymTuSWox_3VNShBo6APIrhzyy2bjqU0hBUyKQltthpLm5BAcpfxy_eXifrussf3oLvz_5i1J6QV_qL9dgRooMlxnTTzDjUO2qcj1a-ZUpekTMyN-IdV4LNV2Y-8PMAbFkAWbH6pfQmaEvHckppLBeYv-BRRWYRgLHMhSYgva9NEndSyQmdPtIe-g9OH3jFLEqHXjU1cowWhn9T3OpTAcqPCi6vyNNFyxo9cSJ8gpQ',  // Replace with your Bearer token
      'Content-Type': 'application/json',
    };

    try {
      final response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        // Process the data and add it to samplePosts list
        setState(() {
          isLoading = false;
          // samplePosts = data.map<custom_model.SamplePosts>((item) => custom_model.SamplePosts.fromJson(item)).toList();
        });
      } else {
        // Handle error response
        print('Failed to load posts: ${response.statusCode}');
      }
    } catch (e) {
      // Handle exceptions
      print('Error fetching posts: $e');
    }
  }
}
