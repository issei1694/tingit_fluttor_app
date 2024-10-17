import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

class ImportantLinksPage extends StatefulWidget {
  const ImportantLinksPage({super.key});

  @override
  _ImportantLinksPageState createState() => _ImportantLinksPageState();
}

class _ImportantLinksPageState extends State<ImportantLinksPage> {
  List<ImportantLink> importantLinks = [];
  bool isLoading = true;
  String? errorMessage; // To hold error messages

  @override
  void initState() {
    super.initState();
    fetchImportantLinks();
  }

  Future<void> fetchImportantLinks() async {
    try {
      final response = await http.get(
        Uri.parse('https://gatewayapi.eela.tech/api/v1/link-type?app=1234562'),
        headers: {
          'Authorization': 'Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiI5IiwianRpIjoiZjY5ZmNjY2Y0MzY3YmMxYzBjNzUxY2ZmNjM2OTI2MzQxNmZkN2RjMDI3M2I1MGY0MGZlMTU5YzE0MzAxNzUzNzA0MDBmNDEzOTg0NTUwMTEiLCJpYXQiOjE3MTQwNDA0NDUuNTE0NjQyLCJuYmYiOjE3MTQwNDA0NDUuNTE0NjQ1LCJleHAiOjE3NDU1NzY0NDUuNTA5MDg4LCJzdWIiOiIyMDQiLCJzY29wZXMiOltdfQ.FuLXdKfwaz99eLmU9k5GGPWNs2Ml4CkmeOU-zEAoqH-dGZE9PYbgIQOi0OegdUXV_H2rOoHT9MJv9Y860FP5Wam2dkhbTbx-K_J_th8I8y7Vk2boDezgde-wxhE3VUD90y7YHu7yLJUMpRlLJqqkSzwy-IP8RpXjPGFbHDzByJTKErvNuyQOfQg7YLmFyL6gTbM6IdNPJmnu6874dmHBKlhbyUAiK8XQ4ut78S1ddy4CvNAXi_X23mON6piBX54KZYEvCLSLediEWGWC0dwACVyVpcgAXTBBqjdg269-XvKreIKmTSshTrCNUAZtK93kK6DF4DRwbCC8O8UoyhkYYay58VM-iE4F5Ll7U_PnIhvD0XK-jRgu0N67Nadb_YV3h7IGGfd8X2C7qOlvoUwUNEqLnKPIesE-CKX3aM4J8Lz7T_eq_PzzJeNRrhzzvQXFQIymTuSWox_3VNShBo6APIrhzyy2bjqU0hBUyKQltthpLm5BAcpfxy_eXifrussf3oLvz_5i1J6QV_qL9dgRooMlxnTTzDjUO2qcj1a-ZUpekTMyN-IdV4LNV2Y-8PMAbFkAWbH6pfQmaEvHckppLBeYv-BRRWYRgLHMhSYgva9NEndSyQmdPtIe-g9OH3jFLEqHXjU1cowWhn9T3OpTAcqPCi6vyNNFyxo9cSJ8gpQ', // Replace with your actual token
        },
      );

      if (response.statusCode == 200) {
        setState(() {
          importantLinks = parseLinks(json.decode(response.body)['data']);
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = 'Failed to load links: ${response.statusCode}';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Exception occurred: $e';
        isLoading = false;
      });
    }
  }

  List<ImportantLink> parseLinks(List<dynamic> data) {
    return data.map((item) {
      return ImportantLink.fromJson(item);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Important Links"),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
          ? Center(child: Text(errorMessage!))
          : SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: importantLinks.map((link) {
            return buildLinkCard(link);
          }).toList(),
        ),
      ),
    );
  }

  Widget buildLinkCard(ImportantLink link) {
    return Card(
      margin: const EdgeInsets.all(10),
      elevation: 5,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            title: Row(
              children: [
                Flexible(
                  child: Text(
                    link.name,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    link.description ?? 'No Description',
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.right,
                  ),
                ),
              ],
            ),
            subtitle: Text(link.url ?? 'No URL'), // Corrected to link.url
            onTap: () async {
              if (link.url != null) {
                final Uri url = Uri.parse(link.url!);
                if (await canLaunch(url.toString())) {
                  await launch(url.toString());
                } else {
                  throw 'Could not launch $url';
                }
              }
            },
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              onPressed: () {
                if (link.url != null) {
                  final Uri url = Uri.parse(link.url!);
                  launch(url.toString()); // Open link
                }
              },
              child: const Text("OPEN LINK"),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}

class ImportantLink {
  final int id;
  final String name;
  final String? description;
  final String? url;

  ImportantLink({
    required this.id,
    required this.name,
    this.description,
    this.url,
  });

  factory ImportantLink.fromJson(Map<String, dynamic> json) {
    return ImportantLink(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      url: json['url'], // Ensure this matches your API's response
    );
  }
}
