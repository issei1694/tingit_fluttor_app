import 'package:flutter/material.dart';
import 'package:tinggit/screens/text_field.dart';


class ReferForm extends StatelessWidget {
  final ReferralCodeTextController = TextEditingController();
  final ReferralByTextController = TextEditingController();
  final FirstNameTextController = TextEditingController();
  final LastNameTextController = TextEditingController();
  final AadhaarNumberTextController = TextEditingController();
  final DOBTextController = TextEditingController();
  final ContactNumberTextController = TextEditingController();
  final EmailTextController = TextEditingController();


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
                    color: Colors.indigoAccent,
                    height: 50, // Give it a height to be visible
                    child: Center(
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
                        color: Colors.indigoAccent,
                        borderRadius: BorderRadius.circular(10.0), // Make border round
                      ),
                      height: 40,
                      width: 290,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Container(
                            height: 30,
                            width: 40,
                            color: Colors.grey[400], // Set background color
                            child: Center(
                              child: IconButton(
                                icon: Center(child: Icon(Icons.arrow_back_ios)),
                                color: Colors.black, // Set icon color
                                onPressed: () {
                                  // Handle previous button press
                                },
                              ),
                            ),
                          ),
                          Container(
                            height: 30,
                            width: 40,
                            color: Colors.grey[400], // Set background color
                            child: Center(
                              child: IconButton(
                                icon: Center(child: Icon(Icons.arrow_forward_ios)),
                                color: Colors.black, // Set icon color
                                onPressed: () {
                                  // Handle previous button press
                                },
                              ),
                            ),
                          ),
                          Container(
                            height: 30,
                            width: 40,
                            color: Colors.white, // Set background color
                            child: Center(
                                child: Text(
                                  "Reset",
                                  style: TextStyle(
                                    color: Colors.indigoAccent,
                                  ),
                                )
                            ),
                          ),
                          Container(
                            height: 30,
                            width: 40,
                            color: Colors.white, // Set background color
                            child: Center(
                              child: Text(
                                "Next",
                                style: TextStyle(
                                  color: Colors.indigoAccent,
                                ),
                              )
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  MyTextField(
                    controller: ReferralCodeTextController,
                    hintText: 'Referral code',
                    obscureText: false,
                  ),
                  SizedBox(height: 25),
                  MyTextField(
                    controller: ReferralByTextController,
                    hintText: 'Referral By',
                    obscureText: true,
                  ),
                  SizedBox(height: 25),
                  MyTextField(
                    controller: FirstNameTextController,
                    hintText: 'First Name',
                    obscureText: false,
                  ),
                  SizedBox(height: 25),
                  MyTextField(
                    controller: LastNameTextController,
                    hintText: 'Last Name',
                    obscureText: false,
                  ),
                  SizedBox(height: 25),
                  MyTextField(
                    controller: AadhaarNumberTextController,
                    hintText: 'Aadhaar Number',
                    obscureText: false,
                  ),
                  SizedBox(height: 25),
                  MyTextField(
                    controller: DOBTextController,
                    hintText: 'DOB',
                    obscureText: false,
                  ),
                  SizedBox(height: 25),
                  MyTextField(
                    controller: ContactNumberTextController,
                    hintText: 'Contact Number',
                    obscureText: false,
                  ),
                  SizedBox(height: 25),
                  MyTextField(
                    controller: EmailTextController,
                    hintText: 'Email',
                    obscureText: false,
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
