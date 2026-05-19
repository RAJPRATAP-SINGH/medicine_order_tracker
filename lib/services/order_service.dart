import 'dart:convert';
import '../models/order_model.dart';

class OrderService {
  Future<List<OrderModel>> fetchOrders() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    final jsonList = jsonDecode(_mockData) as List<dynamic>;
    return jsonList.map((json) => OrderModel.fromJson(json)).toList();
  }

  static const String _mockData = '''
  [
    {
      "id": "ORD1001",
      "medicineName": "Amoxicillin 500mg",
      "quantity": 2,
      "price": 12.50,
      "deliveryAddress": "123 Health Ave, Wellness City",
      "orderDate": "2023-11-01T10:00:00Z",
      "status": "delivered"
    },
    {
      "id": "ORD1002",
      "medicineName": "Ibuprofen 400mg",
      "quantity": 5,
      "price": 8.99,
      "deliveryAddress": "456 Recovery Blvd, Health Town",
      "orderDate": "2023-11-03T14:30:00Z",
      "status": "shipped"
    },
    {
      "id": "ORD1003",
      "medicineName": "Vitamin C 1000mg",
      "quantity": 1,
      "price": 15.00,
      "deliveryAddress": "789 Immunity St, Shield City",
      "orderDate": "2023-11-05T09:15:00Z",
      "status": "packed"
    },
    {
      "id": "ORD1004",
      "medicineName": "Paracetamol 500mg",
      "quantity": 3,
      "price": 5.49,
      "deliveryAddress": "321 Relief Dr, Comfort Zone",
      "orderDate": "2023-11-06T16:45:00Z",
      "status": "ordered"
    }
  ]
  ''';
}
