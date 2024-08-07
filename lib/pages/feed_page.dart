import 'package:flutter/material.dart';
import 'package:tinggit/screens/service_api_call.dart'; 

import '../services/api_service.dart'; 


 

class HelloScreen extends StatefulWidget { 

  @override 

  _HelloScreenState createState() => _HelloScreenState(); 

} 

 

class _HelloScreenState extends State<HelloScreen> { 

  late Future<Map<String, dynamic>> _helloData; 

 

  @override 

  void initState() { 

    super.initState(); 

    // Fetch data when the widget is initialized 

    // _helloData = ApiService().getHelloData(); 

  } 

 

  @override 

  Widget build(BuildContext context) { 

    return Scaffold( 

      appBar: AppBar( 

        title: Text('Hello Screen'), 

      ), 

      // body: FutureBuilder<Map<String, dynamic>>( 

      //   future: _helloData, 

      //   builder: (context, snapshot) { 

      //     if (snapshot.connectionState == ConnectionState.waiting) { 

      //       // Show a loading indicator while waiting for data 

      //       return Center(child: CircularProgressIndicator()); 

      //     } else if (snapshot.hasError) { 

      //       // Show an error message if something went wrong 

      //       String errorMessage = 'An error occurred'; 

      //       if (snapshot.error is ApiError) { 

      //         errorMessage = (snapshot.error as ApiError).message; 

      //       } 

      //       return Center(child: Text(errorMessage)); 

      //     } else if (snapshot.hasData) { 

      //       // Render the data if available 

      //       final data = snapshot.data!; 

      //       return Center( 

      //         child: Text('Hello, ${data['name']}!'), 

      //       ); 

      //     } else { 

      //       // Fallback for unexpected states 

      //       return Center(child: Text('No data available')); 

      //     } 

      //   }, 

      // ), 

    ); 

  } 

}