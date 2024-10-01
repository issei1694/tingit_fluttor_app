import 'package:flutter/material.dart';
import 'package:material_color_utilities/material_color_utilities.dart';
import 'package:tinggit/components/uicomponents/text_field.dart';


class ReferForm extends StatelessWidget {
  final ReferralCodeTextController = TextEditingController();
  final ReferralByTextController = TextEditingController();
  final FirstNameTextController = TextEditingController();
  final LastNameTextController = TextEditingController();
  final AadhaarNumberTextController = TextEditingController();
  final DOBTextController = TextEditingController();
  final ContactNumberTextController = TextEditingController();
  final EmailTextController = TextEditingController();

  ReferForm({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent, // Make background transparent
      body: Align(
        alignment: Alignment.centerRight,
        child: FractionallySizedBox(
          widthFactor: 0.9, // Adjust this value to change the width
          child: Container(
            color: Colors.white,
            child: SingleChildScrollView( // Make the page scrollable
              child: Column(
                children: [
                  Container(
                    color: Colors.lightBlueAccent,
                    height: 50, // Give it a height to be visible
                    child: const Center(
                      child: Text(
                        "Referral Questions",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(30.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.lightBlueAccent,
                        borderRadius: BorderRadius.circular(10.0), // Make border round
                      ),
                      height: 45,
                      width: 290,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Container(
                            height: 27,
                            width: 40,
                            decoration: BoxDecoration(
                              color: Colors.grey[400], // Set background color
                              borderRadius: BorderRadius.circular(8), // Rounded corners
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2), // Shadow color
                                  spreadRadius: 2, // Spread radius
                                  blurRadius: 5, // Blur radius
                                  offset: const Offset(0, 3), // Shadow position
                                ),
                              ],
                            ),
                            child: Center(
                              child: Transform.scale(
                                scale: 0.6, // Scale down the icon
                                child: IconButton(
                                  icon: const Icon(Icons.arrow_back_ios),
                                  color: Colors.grey, // Set icon color
                                  onPressed: () {
                                    // Handle button press
                                  },
                                ),
                              ),
                            ),
                          ),
                          Container(
                            height: 27,
                            width: 40,
                            decoration: BoxDecoration(
                              color: Colors.indigo, // Set background color
                              borderRadius: BorderRadius.circular(8), // Rounded corners
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2), // Shadow color
                                  spreadRadius: 2, // Spread radius
                                  blurRadius: 5, // Blur radius
                                  offset: const Offset(0, 3), // Shadow position
                                ),
                              ],
                            ),
                            child: Center(
                              child: Transform.scale(
                                scale: 0.6, // Scale down the icon
                                child: IconButton(
                                  icon: const Icon(Icons.arrow_forward_ios),
                                  color: Colors.white, // Set icon color
                                  onPressed: () {
                                    // Handle button press
                                  },
                                ),
                              ),
                            ),
                          ),
                          Container(
                            height: 27,
                            width: 60,
                            decoration: BoxDecoration(
                              color: Colors.white, // Set background color
                              borderRadius: BorderRadius.circular(8), // Rounded corners
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2), // Shadow color
                                  spreadRadius: 2, // Spread radius
                                  blurRadius: 5, // Blur radius
                                  offset: const Offset(0, 3), // Shadow position
                                ),
                              ],
                            ),
                            child: const Center(
                              child: Text(
                                "Reset",
                                style: TextStyle(
                                  color: Colors.indigo,
                                ),
                              ),
                            ),
                          ),
                          Container(
                            height: 27,
                            width: 60,
                            decoration: BoxDecoration(
                              color: Colors.indigo, // Set background color
                              borderRadius: BorderRadius.circular(8), // Rounded corners
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2), // Shadow color
                                  spreadRadius: 2, // Spread radius
                                  blurRadius: 5, // Blur radius
                                  offset: const Offset(0, 3), // Shadow position
                                ),
                              ],
                            ),
                            child: const Center(
                              child: Text(
                                "Reset",
                                style: TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 26.0),
                        child: SizedBox(
                          height: 90,
                          width: 300,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white, // Set background color
                              borderRadius: BorderRadius.circular(8), // Rounded corners
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2), // Shadow color
                                  spreadRadius: 2, // Spread radius
                                  blurRadius: 5, // Blur radius
                                  offset: const Offset(0, 3), // Shadow position
                                ),
                              ],
                            ),
                            child: Stack(
                              children: [
                                Positioned(
                                  top: 20,
                                  left: 50,
                                  child: Container(
                                    width: 30,
                                    height: 30,
                                    decoration: const BoxDecoration(
                                      color: Colors.indigo,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                                const Positioned(
                                  top: 54,
                                  left: 20,
                                child: Text(
                                  "Provide a referral",
                                  style: TextStyle(
                                    fontSize: 13,
                                  ),
                                ),
                                ),
                                const Positioned(
                                  top: 25,
                                  left: 61,
                                  child: Text(
                                    "1",
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  top: 20,
                                  right: 55,
                                  child: Container(
                                    width: 30,
                                    height: 30,
                                    decoration: const BoxDecoration(
                                      color: Colors.grey,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                                const Positioned(
                                  top: 54,
                                  right: 20,
                                  child: Text(
                                    "Referral Questions",
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                                const Positioned(
                                  top: 25,
                                  right: 66,
                                  child: Text(
                                    "2",
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                )
                              ],
                            ),

                          ),
                        ),
                      )
                    ]
                  ),
                  Column(
                    children: [
                      const SizedBox(height: 35),
                      MyTextField(
                        controller: ReferralCodeTextController,
                        hintText: 'Referral code',
                        obscureText: false,
                      ),
                      const SizedBox(height: 15),
                      MyTextField(
                        controller: ReferralByTextController,
                        hintText: 'Referral By',
                        obscureText: true,
                      ),
                      const SizedBox(height: 15),
                      MyTextField(
                        controller: FirstNameTextController,
                        hintText: 'First Name',
                        obscureText: false,
                      ),
                      const SizedBox(height: 15),
                      MyTextField(
                        controller: LastNameTextController,
                        hintText: 'Last Name',
                        obscureText: false,
                      ),
                      const SizedBox(height: 15),
                      MyTextField(
                        controller: AadhaarNumberTextController,
                        hintText: 'Aadhaar Number',
                        obscureText: false,
                      ),
                      const SizedBox(height: 15),
                      MyTextField(
                        controller: DOBTextController,
                        hintText: 'DOB',
                        obscureText: false,
                      ),
                      const SizedBox(height: 15),
                      MyTextField(
                        controller: ContactNumberTextController,
                        hintText: 'Contact Number',
                        obscureText: false,
                      ),
                      const SizedBox(height: 15),
                      MyTextField(
                        controller: EmailTextController,
                        hintText: 'Email',
                        obscureText: false,
                      ),
                    ],
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
