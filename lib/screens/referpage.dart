import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tinggit/screens/refer_form.dart';
import 'package:tinggit/components/uicomponents/refferbutton.dart';
import 'package:tinggit/screens/rightslideroute.dart';
import 'custom_navigation_drawer_l.dart';
import 'jobRefrral2.dart';
import 'jobreffrals.dart';
import '../models/model.dart' as custom_model;
import '../models/model.dart';
import 'navigation_drawer.dart';
import 'package:http/http.dart' as http;

class SamplePost extends StatelessWidget {
  final ImageProvider profileImage;
  final String username;
  final ImageProvider postImage;
  final String caption;

  const SamplePost({
    super.key,
    required this.profileImage,
    required this.username,
    required this.postImage,
    required this.caption,
  });


  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        return SingleChildScrollView(
          child: Card(
            color: Colors.white70,
            margin: const EdgeInsets.symmetric(vertical: 8.0),
            elevation: 5,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 30), // Vertical space
                Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: RichText(
                    textAlign: TextAlign.start,
                    text: const TextSpan(
                      children: [
                        TextSpan(
                          text: "Digital Marketing",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(
                          text: " Manager",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20), // Vertical space
                const Row(
                  children: [
                    SizedBox(width: 20,),
                    Padding(
                      padding: EdgeInsets.only(left: 10.0),
                      child: Text(
                        "Department",
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.black54,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    ),
                    SizedBox(width: 80,),
                    Padding(
                        padding: EdgeInsets.only(left: 10.0),
                        child: Text(
                            "Job Type",
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.black54,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                    ),
                  ],
                ),
                const SizedBox(height: 1),
                const Row(
                  children: [
                    SizedBox(width: 20,),
                    Padding(
                        padding: EdgeInsets.only(left: 10.0),
                        child: Text(
                          "Digital Marketing Studio",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        )
                    ),
                    SizedBox(width: 18,),
                    Padding(
                        padding: EdgeInsets.only(left: 10.0),
                        child: Text(
                          "Full Time",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        )
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Row(
                  children: [
                    SizedBox(width: 20,),
                    Padding(
                        padding: EdgeInsets.only(left: 10.0),
                        child: Text(
                          "Job Location",
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.black54,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                    ),
                    SizedBox(width: 40,),
                    Padding(
                        padding: EdgeInsets.only(left: 10.0),
                        child: Text(
                          "Total Exp.",
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.black54,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                    ),
                    SizedBox(width: 20,),
                    Padding(
                        padding: EdgeInsets.only(left: 10.0),
                        child: Text(
                          "No. of Position",
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.black54,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                    ),
                  ],
                ),
                const SizedBox(height: 1),
                const Row(
                  children: [
                    SizedBox(width: 20,),
                    Padding(
                        padding: EdgeInsets.only(left: 10.0),
                        child: Text(
                          "Noida",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        )
                    ),
                    SizedBox(width: 87,),
                    Padding(
                        padding: EdgeInsets.only(left: 10.0),
                        child: Text(
                          "Full Time",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        )
                    ),
                    SizedBox(width: 58,),
                    Padding(
                        padding: EdgeInsets.only(left: 10.0),
                        child: Text(
                          "1",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        )
                    ),
                  ],
                ),
                const SizedBox(height: 10,),
                const Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 28.0),
                      child: Text(
                        "Job Description",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 10,),
                const SizedBox(
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 28.0),
                        child: Text(
                          "The ideal candidate will have a strong",
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        ),

                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 28.0),
                        child: Text(
                          "background in software engineering, with a",
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        ),

                      ),
                    ],
                  ),
                ),
            const SizedBox(
              child: Row(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 28.0),
                    child: Text(
                      "proven track record of delivering high-quality",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                  ),
                ],
              ),
            ),
                const SizedBox(
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 28.0),
                        child: Text(
                          "software solutions. You will work closely with",
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 28.0),
                        child: Text(
                          "our product managers, designers, and other",
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 28.0),
                        child: Text(
                          "engineers to build and maintain our core",
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 28.0),
                        child: Text(
                          "products.",
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20,),

              ],
            ),

          ),
        );
      },
    );
  }
}

  class referpage extends StatefulWidget {
  const referpage({super.key});

  @override
  State<referpage> createState() => _referpageState();
}

class _referpageState extends State<referpage> {
  List<custom_model.SamplePosts> samplePosts = [];
  bool isLoading = true;

  // final TextEditingController _searchController = TextEditingController();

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

    final screenWidth = MediaQuery.of(context).size.width;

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
                width: 200, // Adjust the width to a reasonable size
                height: 200, // Adjust the height to a reasonable size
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
      drawer: const CustomNavigationDrawerl(), // Assign the drawer
      endDrawer: const CustomNavigationDrawer(),// Assign the end drawer
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 0),
            Row(
              children: [
                const SizedBox(width: 10,),
                Align(
                  alignment: Alignment.centerLeft,
                  child: RichText(
                    textAlign: TextAlign.start,
                    text: const TextSpan(
                      children: [
                        TextSpan(
                          text: "Digital Marketing",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(
                          text: " Manager",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 30),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      RightSlideRoute(page: ReferForm()), // Navigate using the custom route
                    );
                  },
                  child: MyReferButton(
                    onTap: () {
                      // _logger.info('Login button pressed');
                    },
                    text: 'REFER',
                  ),
                ),

              ],
            ),
            Container(height: 20,),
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
}