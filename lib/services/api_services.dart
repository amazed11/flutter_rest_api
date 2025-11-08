import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_api_practice/models/product_response_model.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart' show Response;

class ApiServices {
  // Base URL for the API
  static const baseUrl = "https://api.test.com/api";
  static const loginUrl = "/auth/login";
  static const baseUrl2 = "https://fakestoreapi.com";
  static const productUrl = "/products";

  //login api
  static Future<bool> login({
    required BuildContext context,
    required String? email,
    required String? password,
  }) async {
    try {
      //Url construction
      final Uri uri = Uri.parse("$baseUrl$loginUrl");

      //User credentials or data or payload
      Map<String, dynamic> payload = {"email": email, "password": password};

      //Request to server
      Response response = await http.post(uri, body: jsonEncode(payload));

      log(response.body);

      //check login response from server using status code
      if (response.statusCode == 200 || response.statusCode == 201) {
        log("Login successful");
        //Store the token here
        String token = jsonDecode(response.body)['data']['token'];
        //securestorage , database, sharepreferences

        //toast
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Login Successful")));
        return true;
      } else {
        log("Login failed");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("${jsonDecode(response.body)['message']}")),
        );
        return false;
      }
    } catch (e) {
      log("Error during login: $e");
      return false;
    }
  }

  //products api
  static Future<List<ProductResponseModel>?> fetchProducts() async {
    try {
      // URL construction
      final Uri url = Uri.parse("$baseUrl2$productUrl");

      //Request to server
      Response response = await http.get(url);
      log(response.body);

      if (response.statusCode == 200) {
        return productResponseModelFromJson(response.body);
      } else {
        return null;
      }

      //parsing
    } catch (e) {
      log("Error during fetch products $e");
      return null;
    }
  }
}
