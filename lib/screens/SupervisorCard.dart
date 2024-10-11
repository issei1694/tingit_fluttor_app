import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class SupervisorCardPage extends StatefulWidget {
  const SupervisorCardPage({Key? key}) : super(key: key);

  @override
  _SupervisorCardPageState createState() => _SupervisorCardPageState();
}

class _SupervisorCardPageState extends State<SupervisorCardPage> {
  List<dynamic> child = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchChild();
  }

  Future<void> fetchChild() async {
    try {
      final response = await http.get(
        Uri.parse('https://gatewayapi.eela.tech/api/v1/contact-directory?limit=10&page=1&app=1234562'),
        headers: {
          'Authorization': 'Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiI5IiwianRpIjoiZjY5ZmNjY2Y0MzY3YmMxYzBjNzUxY2ZmNjM2OTI2MzQxNmZkN2RjMDI3M2I1MGY0MGZlMTU5YzE0MzAxNzUzNzA0MDBmNDEzOTg0NTUwMTEiLCJpYXQiOjE3MTQwNDA0NDUuNTE0NjQyLCJuYmYiOjE3MTQwNDA0NDUuNTE0NjQ1LCJleHAiOjE3NDU1NzY0NDUuNTA5MDg4LCJzdWIiOiIyMDQiLCJzY29wZXMiOltdfQ.FuLXdKfwaz99eLmU9k5GGPWNs2Ml4CkmeOU-zEAoqH-dGZE9PYbgIQOi0OegdUXV_H2rOoHT9MJv9Y860FP5Wam2dkhbTbx-K_J_th8I8y7Vk2boDezgde-wxhE3VUD90y7YHu7yLJUMpRlLJqqkSzwy-IP8RpXjPGFbHDzByJTKErvNuyQOfQg7YLmFyL6gTbM6IdNPJmnu6874dmHBKlhbyUAiK8XQ4ut78S1ddy4CvNAXi_X23mON6piBX54KZYEvCLSLediEWGWC0dwACVyVpcgAXTBBqjdg269-XvKreIKmTSshTrCNUAZtK93kK6DF4DRwbCC8O8UoyhkYYay58VM-iE4F5Ll7U_PnIhvD0XK-jRgu0N67Nadb_YV3h7IGGfd8X2C7qOlvoUwUNEqLnKPIesE-CKX3aM4J8Lz7T_eq_PzzJeNRrhzzvQXFQIymTuSWox_3VNShBo6APIrhzyy2bjqU0hBUyKQltthpLm5BAcpfxy_eXifrussf3oLvz_5i1J6QV_qL9dgRooMlxnTTzDjUO2qcj1a-ZUpekTMyN-IdV4LNV2Y-8PMAbFkAWbH6pfQmaEvHckppLBeYv-BRRWYRgLHMhSYgva9NEndSyQmdPtIe-g9OH3jFLEqHXjU1cowWhn9T3OpTAcqPCi6vyNNFyxo9cSJ8gpQ', // Replace with valid token
        },
      );

      if (response.statusCode == 200) {
        setState(() {
          child = json.decode(response.body)['data'];
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
        });
        print('Error: ${response.statusCode}');
      }
    } catch (e) {
      print('Exception: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contact Directory"),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: child.map((child) {
            return buildChildCard(child);
          }).toList(),
        ),
      ),
    );
  }

  Widget buildChildCard(dynamic child) {
    return Card(
      margin: const EdgeInsets.all(10),
      elevation: 5,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User's Info
          ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(
                child['user']['userAvatar'] ?? 'https://via.placeholder.com/150',
              ),
            ),
            // Display userName and category in the same row
            title: Row(
              children: [
                // User name aligned to the left
                Text(child['user']['userName'] ?? 'Unknown User'),

                // Spacer between user name and category
                Expanded(child: Container()),

                // Category aligned to the right
                Text(
                  child['category'] ?? 'No Category',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            subtitle: Text(child['user']['email'] ?? 'No Email'),
          ),

          const Divider(),

          // Contact Info and Department (Vertical Layout)
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Display contact number
                Text(
                  "ContactNo: ${child['user']['contactNo'] ?? "N/A"}",
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 5),

                // Display department info
                Text(
                  "Department: ${child['user']['department'] ?? "N/A"}",
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),

          // Add a button to send an email
          TextButton(
            onPressed: () {
              // Future implementation for sending email
            },
            child: const Text("SEND EMAIL"),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
