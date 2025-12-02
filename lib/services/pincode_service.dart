import 'dart:convert';
import 'package:http/http.dart' as http;

class PincodeService {
  Future<String?> fetchAddress(String pin) async {
    try {
      final url = Uri.parse('https://api.postalpincode.in/pincode/$pin');
      final resp = await http.get(url);
      if (resp.statusCode != 200) return null;
      final data = jsonDecode(resp.body);
      if (data is List && data.isNotEmpty) {
        final first = data[0];
        if (first['Status'] == 'Success' && first['PostOffice'] is List && first['PostOffice'].isNotEmpty) {
          final po = first['PostOffice'][0];
          final city = po['Name'] ?? '';
          final dist = po['District'] ?? '';
          final state = po['State'] ?? '';
          final composed = [city, dist, state].where((s) => s != null && s.toString().trim().isNotEmpty).join(', ');
          return composed;
        }
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
