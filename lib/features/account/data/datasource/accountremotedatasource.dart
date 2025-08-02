
import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:bankapp3/features/account/data/models/useraccountmodel.dart';
import 'package:bankapp3/core/network/http_headers_provider.dart';

class AccountRemoteDataSource {
  final String baseUrl = 'http://192.168.15.198:3001';
  final http.Client client;
  final HttpHeadersProvider headersProvider;

  AccountRemoteDataSource({
    required this.client,
    required this.headersProvider,
  });

  Future<UserAccountModel> getinfo({required String id}) async {
    final headers = await headersProvider.getAuthHeaders();

    final response = await client.post(
      Uri.parse('$baseUrl/getinfo'),
      headers: headers,
      body: jsonEncode({'userId': id}),
    );



    if (response.statusCode == 200) {
      try {
        final decodedBody = jsonDecode(response.body);
        return UserAccountModel.fromJson(decodedBody);
      } catch (e) {
        rethrow;
      }
    } else {
      final error = jsonDecode(response.body)?['error'] ?? 'Unknown error';
      throw error;
    }
  }

  Future<String> changeName({required String name}) async {
    final headers = await headersProvider.getAuthHeaders();

    final response = await client.post(
      Uri.parse('$baseUrl/change-name'),
      headers: headers,
      body: jsonEncode({'newName': name}), 
    );

    if (response.statusCode == 200) {
      return 'true';
    } else {
      throw jsonDecode(response.body)['message'];
    }
  }

  Future<String> changeEmail({required String email}) async {
    final headers = await headersProvider.getAuthHeaders();

    final response = await client.post(
      Uri.parse('$baseUrl/change-email'),
      headers: headers,
      body: jsonEncode({'newEmail': email}), 
    );

    if (response.statusCode == 200) {
      return 'true';
    } else {
      throw jsonDecode(response.body)['message'];
    }
  }

  Future<String> changePhoneNumber({required String number}) async {
    final headers = await headersProvider.getAuthHeaders();

    final response = await client.post(
      Uri.parse('$baseUrl/change-phone'),
      headers: headers,
      body: jsonEncode({'newPhoneNumber': number}), 
    );

    if (response.statusCode == 200) {
      return 'true';
    } else {
      throw jsonDecode(response.body)['message'];
    }
  }

  Future<String> chargeAnotherAccount({
    required String cardNumber1,
    required String cardNumber2,
    required String amount, 
  }) async {
    final headers = await headersProvider.getAuthHeaders();

    final response = await client.post(
      Uri.parse('$baseUrl/charge-account'),
      headers: headers,
      body: jsonEncode({
        'cardNumber1': cardNumber1,
        'cardNumber2': cardNumber2,
        'ammount': amount, 
      }),
    );
  

    if (response.statusCode == 200) {
      return 'true';
    } else {
      throw jsonDecode(response.body)['message'];
    }
  }
}
