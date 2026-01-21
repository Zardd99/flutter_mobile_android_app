import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../core/constants/api_constants.dart';
import '../../../core/models/menu_item.dart';
import '../../../core/models/category.dart';
import '../../../core/utils/debug_utils.dart';

class MenuService {
  final http.Client _client = http.Client();

  Future<List<MenuItem>> getMenuItems() async {
    try {
      print('Fetching menu items from: $baseUrl/menu');

      final response = await _client.get(
        Uri.parse('$baseUrl/menu'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      );

      // Debug the response
      DebugUtils.printResponse(response, endpoint: '/menu');

      if (response.statusCode == 200) {
        // Check if response body is valid JSON
        if (response.body.isEmpty) {
          throw Exception('Server returned empty response');
        }

        try {
          // Try parsing as a List
          final List data = jsonDecode(response.body);
          print('Successfully parsed ${data.length} menu items');
          return data.map((e) => MenuItem.fromJson(e)).toList();
        } catch (e) {
          // Maybe it's wrapped in a 'data' field
          try {
            final Map<String, dynamic> data = jsonDecode(response.body);
            if (data.containsKey('data')) {
              final List items = data['data'] as List;
              print(
                'Successfully parsed ${items.length} menu items from data field',
              );
              return items.map((e) => MenuItem.fromJson(e)).toList();
            } else if (data.containsKey('menuItems')) {
              final List items = data['menuItems'] as List;
              print(
                'Successfully parsed ${items.length} menu items from menuItems field',
              );
              return items.map((e) => MenuItem.fromJson(e)).toList();
            } else {
              throw Exception(
                'Response does not contain expected data structure',
              );
            }
          } catch (e2) {
            throw Exception('Failed to parse response: $e2');
          }
        }
      } else {
        throw Exception(
          'Failed to load menu items. Status: ${response.statusCode}, '
          'Body: ${response.body.isNotEmpty ? response.body.substring(0, 200) : "Empty body"}',
        );
      }
    } catch (e) {
      print('Error in getMenuItems: $e');
      rethrow;
    }
  }

  Future<List<Category>> getCategories() async {
    try {
      print('Fetching categories from: $baseUrl/category');

      final response = await _client.get(
        Uri.parse('$baseUrl/category'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      );

      // Debug the response
      DebugUtils.printResponse(response, endpoint: '/category');

      if (response.statusCode == 200) {
        if (response.body.isEmpty) {
          throw Exception('Server returned empty response');
        }

        try {
          final dynamic data = jsonDecode(response.body);

          // Handle different response formats
          if (data is List) {
            print('Successfully parsed ${data.length} categories as List');
            return data.map((e) => Category.fromJson(e)).toList();
          } else if (data is Map) {
            if (data.containsKey('data') && data['data'] is List) {
              final List categories = data['data'] as List;
              print(
                'Successfully parsed ${categories.length} categories from data field',
              );
              return categories.map((e) => Category.fromJson(e)).toList();
            } else if (data.containsKey('categories') &&
                data['categories'] is List) {
              final List categories = data['categories'] as List;
              print(
                'Successfully parsed ${categories.length} categories from categories field',
              );
              return categories.map((e) => Category.fromJson(e)).toList();
            } else {
              // Try to see what keys are available
              print('Available keys in response: ${data.keys.join(', ')}');
              throw Exception(
                'Response does not contain expected data structure',
              );
            }
          } else {
            throw Exception('Unexpected response format: ${data.runtimeType}');
          }
        } catch (e) {
          throw Exception(
            'Failed to parse categories: $e\nResponse: ${response.body.substring(0, 200)}',
          );
        }
      } else {
        throw Exception(
          'Failed to load categories. Status: ${response.statusCode}, '
          'Body: ${response.body.isNotEmpty ? response.body.substring(0, 200) : "Empty body"}',
        );
      }
    } catch (e) {
      print('Error in getCategories: $e');
      rethrow;
    }
  }
}
