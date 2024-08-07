import 'dart:convert';

// Define the ApiError class that extends the built-in Exception class
class ApiError implements Exception {
  final String code;
  final String status;
  final String title;
  final String detail;
  final dynamic response;
  final String message;

  // Constructor to initialize the ApiError instance with appropriate details
  ApiError(this.response)
      : code = response != null && response['errors'] != null && response['errors'].isNotEmpty
      ? response['errors'][0]['code'] ?? 'Unknown code'
      : 'Unknown code',
        status = response != null && response['errors'] != null && response['errors'].isNotEmpty
            ? response['errors'][0]['status'] ?? 'Unknown status'
            : 'Unknown status',
        title = response != null && response['errors'] != null && response['errors'].isNotEmpty
            ? response['errors'][0]['title'] ?? 'Unknown title'
            : 'Unknown title',
        detail = response != null && response['errors'] != null && response['errors'].isNotEmpty
            ? response['errors'][0]['detail'] ?? 'Unknown detail'
            : 'Unknown detail',
        message = response != null && response['errors'] != null && response['errors'].isNotEmpty
            ? _getErrorMessage(response['errors'][0])
            : 'An unknown error occurred';

  // Method to generate an appropriate error message based on the error details
  static String _getErrorMessage(Map<String, dynamic> error) {
    if (error['detail'] == 'The request does not contain a valid email') {
      return "Your account is not registered with us. Follow this link to set up your account: "
          "<a href='https://tinggit.com/contact' target='_blank'>https://tinggit.com/contact</a>";
    }
    return error['detail'] ?? 'An error occurred';
  }

  @override
  String toString() => 'ApiError: $message (Code: $code, Status: $status)';

  // Method to display a stack trace if needed
  @override
  StackTrace? get stackTrace => StackTrace.current;
}

void main() {
  // Example usage of the ApiError class
  try {
    // Simulating an API error response
    var apiResponse = jsonDecode('''
      {
        "errors": [
          {
            "code": "InvalidEmail",
            "status": "400",
            "title": "Bad Request",
            "detail": "The request does not contain a valid email"
          }
        ]
      }
    ''');

    // Throwing the custom ApiError exception
    throw ApiError(apiResponse);
  } catch (e) {
    // Catching and handling the ApiError exception
    if (e is ApiError) {
      print('Caught an API error: ${e.message}');
    } else {
      print('An unknown error occurred: $e');
    }
  }
}