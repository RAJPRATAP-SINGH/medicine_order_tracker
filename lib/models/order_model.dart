enum OrderStatus {
  ordered,
  packed,
  shipped,
  delivered
}

class OrderModel {
  final String id;
  final String medicineName;
  final int quantity;
  final double price;
  final String deliveryAddress;
  final DateTime orderDate;
  final OrderStatus status;

  OrderModel({
    required this.id,
    required this.medicineName,
    required this.quantity,
    required this.price,
    required this.deliveryAddress,
    required this.orderDate,
    required this.status,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      medicineName: json['medicineName'],
      quantity: json['quantity'],
      price: json['price'].toDouble(),
      deliveryAddress: json['deliveryAddress'],
      orderDate: DateTime.parse(json['orderDate']),
      status: OrderStatus.values.firstWhere(
        (e) => e.toString() == 'OrderStatus.${json['status']}',
        orElse: () => OrderStatus.ordered,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'medicineName': medicineName,
      'quantity': quantity,
      'price': price,
      'deliveryAddress': deliveryAddress,
      'orderDate': orderDate.toIso8601String(),
      'status': status.toString().split('.').last,
    };
  }
}
