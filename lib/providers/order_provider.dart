import 'package:flutter/foundation.dart';
import '../models/order_model.dart';
import '../services/order_service.dart';

class OrderProvider with ChangeNotifier {
  final OrderService _orderService = OrderService();

  List<OrderModel> _orders = [];
  List<OrderModel> _filteredOrders = [];
  bool _isLoading = false;
  String _error = '';
  String _searchQuery = '';

  List<OrderModel> get orders => _filteredOrders;
  bool get isLoading => _isLoading;
  String get error => _error;
  String get searchQuery => _searchQuery;

  OrderProvider() {
    fetchOrders();
  }

  Future<void> fetchOrders() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _orders = await _orderService.fetchOrders();
      _applySearchFilter();
    } catch (e) {
      _error = 'Failed to load orders: \$e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void search(String query) {
    _searchQuery = query;
    _applySearchFilter();
    notifyListeners();
  }

  void _applySearchFilter() {
    if (_searchQuery.isEmpty) {
      _filteredOrders = List.from(_orders);
    } else {
      final lowerCaseQuery = _searchQuery.toLowerCase();
      _filteredOrders = _orders.where((order) {
        return order.id.toLowerCase().contains(lowerCaseQuery) ||
               order.medicineName.toLowerCase().contains(lowerCaseQuery);
      }).toList();
    }
  }
}
