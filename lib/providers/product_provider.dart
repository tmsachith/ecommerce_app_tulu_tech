import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../services/api_service.dart';

class ProductProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Product> _products = [];
  bool _isLoading = false;
  bool _hasMore = true;
  int _currentSkip = 0;
  final int _limit = 30;
  int _total = 0;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  bool get hasMore => _hasMore;

  Future<void> fetchProducts({bool refresh = false}) async {
    if (_isLoading) return;

    if (refresh) {
      _currentSkip = 0;
      _products.clear();
      _hasMore = true;
    }

    if (!_hasMore) return;

    _isLoading = true;
    notifyListeners();

    try {
      final result = await _apiService.fetchProducts(
        skip: _currentSkip,
        limit: _limit,
      );

      final List<Product> newProducts = result['products'];
      _total = result['total'];

      _products.addAll(newProducts);
      _currentSkip += newProducts.length;
      _hasMore = _products.length < _total;
    } catch (e) {
      print('Error fetching products: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
