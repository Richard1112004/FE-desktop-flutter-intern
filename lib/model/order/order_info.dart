class OrderInfo {
  final int orderId;
  final DateTime createdAt;
  final double total;
  final String status;
  final String email;

  OrderInfo({
    required this.orderId,
    required this.createdAt,
    required this.total,
    required this.status,
    required this.email,
  });

  factory OrderInfo.fromJson(Map<String, dynamic> json) {
    return OrderInfo(
      orderId: json['id'] ?? 0, // API returns 'id', not 'orderId'
      createdAt: DateTime.parse(
        json['createdAt'] ?? DateTime.now().toIso8601String(),
      ),
      total: (json['total'] ?? 0).toDouble(),
      status: json['status'] ?? '',
      email: json['email'] ?? '', // Email is nested in user object
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'createdAt': createdAt.toIso8601String(),
      'total': total,
      'status': status,
      'email': email,
    };
  }

  String get orderIdDisplay => '#$orderId';

  String get statusDisplayName {
    switch (status.toUpperCase()) {
      case 'PENDING':
        return 'Pending';
      case 'SHIPPED':
        return 'Shipped';
      case 'SHIPPING':
        return 'Shipping';
      case 'DELIVERED':
        return 'Delivered';
      case 'CANCELLED':
        return 'Cancelled';
      default:
        return status;
    }
  }

  String get formattedTotal => '\$${total.toStringAsFixed(2)}';

  String get formattedDate {
    return '${createdAt.day}/${createdAt.month}/${createdAt.year}';
  }

  String get formattedDateTime {
    return '${createdAt.day}/${createdAt.month}/${createdAt.year} ${createdAt.hour}:${createdAt.minute.toString().padLeft(2, '0')}';
  }

  String get customerName => email.split('@')[0];

  bool get isPending {
    return status.toUpperCase() == 'PENDING';
  }

  bool get isShipped {
    return status.toUpperCase() == 'SHIPPED';
  }

  bool get isCancelled {
    return status.toUpperCase() == 'CANCELLED';
  }

  // Static method to create mock data for testing
  static List<OrderInfo> getMockOrders() {
    final mockData = [
      {
        "orderId": 1,
        "createdAt": "2025-08-02T21:17:14.520594",
        "total": 2098,
        "status": "SHIPPED",
        "email": "hung.nguyenkhmt22@hcmut.edu.vn",
      },
      {
        "orderId": 23,
        "createdAt": "2025-08-09T21:13:03.637566",
        "total": 1,
        "status": "PENDING",
        "email": "hung.nguyenkhmt22@hcmut.edu.vn",
      },
      {
        "orderId": 24,
        "createdAt": "2025-08-09T21:16:12",
        "total": 2,
        "status": "PENDING",
        "email": "hung.nguyenkhmt22@hcmut.edu.vn",
      },
      {
        "orderId": 22,
        "createdAt": "2025-08-07T16:50:07.600191",
        "total": 21500,
        "status": "SHIPPING",
        "email": "hung.nguyenkhmt22@hcmut.edu.vn",
      },
      {
        "orderId": 25,
        "createdAt": "2025-08-10T11:58:13",
        "total": 12,
        "status": "PENDING",
        "email": "hung.nguyenkhmt22@hcmut.edu.vn",
      },
    ];

    return mockData.map((orderJson) => OrderInfo.fromJson(orderJson)).toList();
  }

  @override
  String toString() {
    return 'OrderInfo{orderId: $orderId, createdAt: $createdAt, total: $total, status: $status, email: $email}';
  }
}
