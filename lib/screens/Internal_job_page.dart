import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class JobPage extends StatefulWidget {
  const JobPage({super.key});

  @override
  _JobPageState createState() => _JobPageState();
}

class _JobPageState extends State<JobPage> {
  List<dynamic>? jobData;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchJobdata();
  }

  Future<void> fetchJobdata() async {
    try {
      final response = await http.get(
        Uri.parse(
            'https://gatewayapi.eela.tech/api/v1/jobs/new-filter?limit=10&page=1&employmentTypeId=1&app=1234562'),
        headers: {
          'Authorization':
          'Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiI5IiwianRpIjoiZjY5ZmNjY2Y0MzY3YmMxYzBjNzUxY2ZmNjM2OTI2MzQxNmZkN2RjMDI3M2I1MGY0MGZlMTU5YzE0MzAxNzUzNzA0MDBmNDEzOTg0NTUwMTEiLCJpYXQiOjE3MTQwNDA0NDUuNTE0NjQyLCJuYmYiOjE3MTQwNDA0NDUuNTE0NjQ1LCJleHAiOjE3NDU1NzY0NDUuNTA5MDg4LCJzdWIiOiIyMDQiLCJzY29wZXMiOltdfQ.FuLXdKfwaz99eLmU9k5GGPWNs2Ml4CkmeOU-zEAoqH-dGZE9PYbgIQOi0OegdUXV_H2rOoHT9MJv9Y860FP5Wam2dkhbTbx-K_J_th8I8y7Vk2boDezgde-wxhE3VUD90y7YHu7yLJUMpRlLJqqkSzwy-IP8RpXjPGFbHDzByJTKErvNuyQOfQg7YLmFyL6gTbM6IdNPJmnu6874dmHBKlhbyUAiK8XQ4ut78S1ddy4CvNAXi_X23mON6piBX54KZYEvCLSLediEWGWC0dwACVyVpcgAXTBBqjdg269-XvKreIKmTSshTrCNUAZtK93kK6DF4DRwbCC8O8UoyhkYYay58VM-iE4F5Ll7U_PnIhvD0XK-jRgu0N67Nadb_YV3h7IGGfd8X2C7qOlvoUwUNEqLnKPIesE-CKX3aM4J8Lz7T_eq_PzzJeNRrhzzvQXFQIymTuSWox_3VNShBo6APIrhzyy2bjqU0hBUyKQltthpLm5BAcpfxy_eXifrussf3oLvz_5i1J6QV_qL9dgRooMlxnTTzDjUO2qcj1a-ZUpekTMyN-IdV4LNV2Y-8PMAbFkAWbH6pfQmaEvHckppLBeYv-BRRWYRgLHMhSYgva9NEndSyQmdPtIe-g9OH3jFLEqHXjU1cowWhn9T3OpTAcqPCi6vyNNFyxo9cSJ8gpQ',
        },
      );

      if (response.statusCode == 200) {
        setState(() {
          jobData = json.decode(response.body)['data'];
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
        title: const Text("Job Announcements"),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : jobData == null || jobData!.isEmpty
          ? const Center(child: Text('No jobs available'))
          : SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: jobData!.map((job) {
            return buildJobCard(job); // Build the job card with data
          }).toList(),
        ),
      ),
    );
  }

  Widget buildJobCard(dynamic job) {
    return Card(
      margin: const EdgeInsets.all(10),
      elevation: 5,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Job Title
          ListTile(
            title: Text(job['jobTitle'] ?? 'Unknown Job Title'),
            subtitle: Text(
              job['jobDescription'] != null
                  ? (job['jobDescription'] as String)
                  .replaceAll('<p>', '')
                  .replaceAll('</p>', '') // Remove HTML tags
                  : 'No description available',
            ),
          ),

          const Divider(),

          // Job State and Job Application Count
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "State: ${job ['location'] ['state'] ['state'] ?? 'Unknown'}",
                  style: const TextStyle(fontSize: 16),
                ),
                Text(
                  "Applications: ${job['jobApplication'] ?? 0}",
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),

          // Job Location (if available)
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "Location: ${job['location'] ['city'] ['city'] ?? 'Unknown'}",
              style: const TextStyle(fontSize: 16),
            ),
          ),

          // Additional information (e.g., reactions, comments)
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "JobType (${job['jobType'] ['jobType'] ?? 0})",
                  style: const TextStyle(fontSize: 16 ),
                ),

              ],
            ),
          ),

          // Button to Apply for the Job
          TextButton(
            onPressed: () {
              // Future implementation for applying to the job
            },
            child: const Text("Apply Now"),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
