import 'package:http/http.dart' as http;

import 'dart:convert';



// Define the base URL for the API

const String BASE_URL = 'https://gatewayapi.eela.tech/api';



// Placeholder function for getting the app token

String getAppToken() {

  return '1234560';

}



// Placeholder function for getting the self token

String getSelfToken() {

  return 'Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIzIiwianRpIjoiNDlhY2ZmMmE2YmVmOWVlZTIwMjQ0NDdjMTg5ZWE0N2U3ZGU5YmYwODhlZGFkNDg0MTZjMGNjMTQzNzlhYzAxYzIzZDUzNzJhYWZkY2ZiZTEiLCJpYXQiOjE3MjIyMzA2OTAuOTkxMTcxLCJuYmYiOjE3MjIyMzA2OTAuOTkxMTc0LCJleHAiOjE3NTM3NjY2OTAuOTg3MzI5LCJzdWIiOiI0MyIsInNjb3BlcyI6W119.V3M0g8BFiXLK1sOlzZU8Nw0UNkPfL8qa1SIyNbYZ41oW_0L1TArElX6d1ho4LO_rX7V_SXyxFu4MK5fbIfFwI3lBZOltLvizz-8Y_5l8cNbxYLZdAVn0N6uWnVI9Z4lDJnTCfTDrKqbUStRCNAuxR14h5ggqGPWTVlUo0mrvnA8XzwyMmmHrE9DQmxEBgBbjgh55YpOstINGMk9AbYUSXZ-sqvHwqpQQaLLbzJLoAvuUp9sSKZXUa2Xzru3GlDVYAUOS4GvRg46ED36ZC1ZYmCrb3T58WqWIC3VMpnXbj6eWSDD3ksIh2ouu7eO_KuAcUWoynKwD0pNpxN4eTwSCGDn3H8O0KA8Zs_JReuQiTy2sAqanVsSeB9q5gVqGIBvq14-RN3zSWpxo13CGxx2D0TB980l75FOJuDMvNhwj12ljTGgCMlinzbaMoC_YPBfO1bEe0WUWZwYE7L_n0sxjYYjlKM3bXjaUD-EciUxiO7AnCIJaQLSm1xQ93KYBC0Fo_I60cWaxQ4VkXrydndrffjK36k6u4HVBslBH7rHFiu5c6k4ISOHjM7jX0N7StiYqZTrMBgip9tWQVpVx0UdBmttf3i5kXtPr2DtM-0BTt_nqapRMYKgeD8Q-ls8JgZTLzbB74d-lWiWX3fASZ78uAFa_cwF8WXjOF5nbktF0R_c'; // Truncated token for brevity

}



// Custom exception class for API errors

class ApiError implements Exception {

  final String message;

  ApiError(this.message);



  @override

  String toString() => 'ApiError: $message';

}



class APIService {

  final String baseURL;

  final Map<String, String> endpoints;



  APIService({String? baseURL})

      : baseURL = baseURL ?? BASE_URL,

        endpoints = {

          'surveyList': 'v1/survey',

          'surveyCreate': 'v1/survey',

        };



  // GET request method

  Future<http.Response> get(String endpointKey, {Map<String, dynamic>? params, String? searchParam}) async {

    try {

      String endpoint = endpoints[endpointKey]!;

      if (searchParam != null) {

        endpoint += '/$searchParam';

      }

      params = params ?? {};

      params['app'] = getAppToken();



      final uri = Uri.parse('$baseURL/$endpoint').replace(queryParameters: params);

      final response = await http.get(uri, headers: {

        'Authorization': 'Bearer ${getSelfToken()}',

      });



      if (response.statusCode != 200) {

        throw ApiError('Failed to load data');

      }



      return response;

    } catch (error) {

      throw ApiError('API request failed: $error');

    }

  }



  // POST request method

  Future<http.Response> post(String endpointKey, {dynamic data, String? searchParam}) async {

    try {

      String endpoint = endpoints[endpointKey]!;

      if (searchParam != null) {

        endpoint += '/$searchParam';

      }



      if (data is Map<String, dynamic>) {

        data['app'] = getAppToken();

      } else if (data is http.MultipartRequest) {

        data.fields['app'] = getAppToken();

      } else {

        throw ApiError('Unknown data type');

      }



      final uri = Uri.parse('$baseURL/$endpoint');

      final response = await http.post(uri, headers: {

        'Authorization': 'Bearer ${getSelfToken()}',

        'Content-Type': 'application/json',

      }, body: data is Map ? jsonEncode(data) : data);



      if (response.statusCode != 200) {

        throw ApiError('Failed to post data');

      }



      return response;

    } catch (error) {

      throw ApiError('API request failed: $error');

    }

  }



  // DELETE request method

  Future<http.Response> delete(String endpointKey, {Map<String, dynamic>? params, String? searchParam}) async {

    try {

      String endpoint = endpoints[endpointKey]!;

      if (searchParam != null) {

        endpoint += '/$searchParam';

      }

      params = params ?? {};

      params['app'] = getAppToken();



      final uri = Uri.parse('$baseURL/$endpoint').replace(queryParameters: params);

      final response = await http.delete(uri, headers: {

        'Authorization': 'Bearer ${getSelfToken()}',

      });



      if (response.statusCode != 200) {

        throw ApiError('Failed to delete data');

      }



      return response;

    } catch (error) {

      throw ApiError('API request failed: $error');

    }

  }



  // PUT request method

  Future<http.Response> put(String endpointKey, {Map<String, dynamic>? data, String? searchParam}) async {

    try {

      String endpoint = endpoints[endpointKey]!;

      if (searchParam != null) {

        endpoint += '/$searchParam';

      }

      data = data ?? {};

      data['app'] = getAppToken();



      final uri = Uri.parse('$baseURL/$endpoint');

      final response = await http.put(uri, headers: {

        'Authorization': 'Bearer ${getSelfToken()}',

        'Content-Type': 'application/json',

      }, body: jsonEncode(data));



      if (response.statusCode != 200) {

        throw ApiError('Failed to update data');

      }



      return response;

    } catch (error) {

      throw ApiError('API request failed: $error');

    }

  }

}



void main() {

  // Example usage

  final apiService = APIService();



  // Fetch data

  apiService.get('surveyList').then((response) {

    print('GET Response: ${response.body}');

  }).catchError((error) {

    print('Error: $error');

  });



  // Post data

  apiService.post('surveyCreate', data: {'title': 'New Survey'}).then((response) {

    print('POST Response: ${response.body}');

  }).catchError((error) {

    print('Error: $error');

  });

}

