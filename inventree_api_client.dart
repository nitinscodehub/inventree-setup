import 'dart:convert';
import 'package:http/http.dart' as http;

class InvenTreeApiClient {
  static const String baseUrl = 'http://127.0.0.1:8000/api';
  static const String username = 'admin';
  static const String password = 'admin@123';

  late String _basicAuth;

  InvenTreeApiClient() {
    _basicAuth = base64.encode(utf8.encode('$username:$password'));
  }

  Map<String, String> get _headers => {
    'Authorization': 'Basic $_basicAuth',
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  Future<dynamic> _get(String endpoint) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl$endpoint'),
        headers: _headers,
      );
      return _handleResponse(response);
    } catch (e) {
      throw Exception('Failed to fetch from $endpoint: $e');
    }
  }

  Future<dynamic> _post(String endpoint, Map<String, dynamic> body) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl$endpoint'),
        headers: _headers,
        body: jsonEncode(body),
      );
      return _handleResponse(response);
    } catch (e) {
      throw Exception('Failed to post to $endpoint: $e');
    }
  }

  dynamic _handleResponse(http.Response response) {
    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else if (response.statusCode == 404) {
      throw Exception('Endpoint not found');
    } else if (response.statusCode == 401) {
      throw Exception('Unauthorized - Invalid credentials');
    } else {
      throw Exception('Error ${response.statusCode}: ${response.body}');
    }
  }

  // ==================== PARTS ====================
  Future<List<dynamic>> getParts({int limit = 50, int offset = 0}) async {
    final response = await _get('/part/?limit=$limit&offset=$offset');
    if (response is List) return response;
    if (response is Map && response['results'] != null) return response['results'];
    return [];
  }

  Future<dynamic> getPartDetails(int partId) async {
    return await _get('/part/$partId/');
  }

  Future<List<dynamic>> getPartCategories() async {
    final response = await _get('/part/category/');
    if (response is List) return response;
    if (response is Map && response['results'] != null) return response['results'];
    return [];
  }

  Future<dynamic> createPart(Map<String, dynamic> partData) async {
    return await _post('/part/', partData);
  }

  // ==================== STOCK ====================
  Future<List<dynamic>> getStock({int limit = 50, int offset = 0}) async {
    final response = await _get('/stock/?limit=$limit&offset=$offset');
    if (response is List) return response;
    if (response is Map && response['results'] != null) return response['results'];
    return [];
  }

  Future<dynamic> getStockDetails(int stockId) async {
    return await _get('/stock/$stockId/');
  }

  Future<List<dynamic>> getStockLocations() async {
    final response = await _get('/stock/location/');
    if (response is List) return response;
    if (response is Map && response['results'] != null) return response['results'];
    return [];
  }

  Future<dynamic> getStockTracking(int stockId) async {
    final response = await _get('/stock/tracking/?item=$stockId');
    if (response is List) return response;
    if (response is Map && response['results'] != null) return response['results'];
    return [];
  }

  Future<dynamic> createStock(Map<String, dynamic> stockData) async {
    return await _post('/stock/', stockData);
  }

  // ==================== ORDERS ====================
  Future<List<dynamic>> getPurchaseOrders({int limit = 50, int offset = 0}) async {
    final response = await _get('/order/purchase/?limit=$limit&offset=$offset');
    if (response is List) return response;
    if (response is Map && response['results'] != null) return response['results'];
    return [];
  }

  Future<List<dynamic>> getSalesOrders({int limit = 50, int offset = 0}) async {
    final response = await _get('/order/sales/?limit=$limit&offset=$offset');
    if (response is List) return response;
    if (response is Map && response['results'] != null) return response['results'];
    return [];
  }

  Future<List<dynamic>> getBuildOrders({int limit = 50, int offset = 0}) async {
    final response = await _get('/order/build/?limit=$limit&offset=$offset');
    if (response is List) return response;
    if (response is Map && response['results'] != null) return response['results'];
    return [];
  }

  Future<dynamic> createPurchaseOrder(Map<String, dynamic> orderData) async {
    return await _post('/order/purchase/', orderData);
  }

  // ==================== COMPANIES ====================
  Future<List<dynamic>> getCompanies({int limit = 50, int offset = 0}) async {
    final response = await _get('/company/?limit=$limit&offset=$offset');
    if (response is List) return response;
    if (response is Map && response['results'] != null) return response['results'];
    return [];
  }

  Future<dynamic> getCompanyDetails(int companyId) async {
    return await _get('/company/$companyId/');
  }

  // ==================== SYSTEM INFO ====================
  Future<dynamic> getSystemInfo() async {
    return await _get('/');
  }

  // ==================== DASHBOARD SUMMARY ====================
  Future<Map<String, dynamic>> getDashboardSummary() async {
    try {
      final parts = await getParts(limit: 1000);
      final stock = await getStock(limit: 1000);
      final purchaseOrders = await getPurchaseOrders(limit: 1000);
      final salesOrders = await getSalesOrders(limit: 1000);

      return {
        'totalParts': parts.length,
        'totalStockItems': stock.length,
        'totalPurchaseOrders': purchaseOrders.length,
        'totalSalesOrders': salesOrders.length,
        'lastUpdated': DateTime.now().toIso8601String(),
      };
    } catch (e) {
      throw Exception('Failed to get dashboard summary: $e');
    }
  }
}
