import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';

class PlacesService {
  // IMPORTANT: For production, do not hardcode API keys. Use flutter_dotenv or similar.
  static const String apiKey = "AIzaSyAD0VJVmOdpWEQTvLaUIxYbh3On1HI-NWE";
  static const String _baseUrl = "https://maps.googleapis.com/maps/api/place";

  /// Fetches autocomplete predictions based on a search query.
  Future<List<dynamic>> getAutocomplete(String input) async {
    if (input.isEmpty) return [];

    final String url = "$_baseUrl/autocomplete/json?input=$input&key=$apiKey&components=country:in";

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['status'] == 'OK') {
          return data['predictions'] as List<dynamic>;
        } else {
          debugPrint("Places API Error: ${data['error_message'] ?? data['status']}");
          return [];
        }
      }
    } catch (e) {
      debugPrint("Error fetching autocomplete: $e");
    }
    return [];
  }

  /// Fetches exact latitude and longitude for a given Place ID.
  Future<Map<String, dynamic>?> getPlaceDetails(String placeId) async {
    final String url = "$_baseUrl/details/json?place_id=$placeId&fields=geometry,name&key=$apiKey";

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['status'] == 'OK') {
          final location = data['result']['geometry']['location'];
          final name = data['result']['name'];
          return {
            'lat': location['lat'],
            'lng': location['lng'],
            'name': name,
          };
        }
      }
    } catch (e) {
      debugPrint("Error fetching place details: $e");
    }
    return null;
  }
}
