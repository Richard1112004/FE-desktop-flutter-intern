class RecentOrder {
  final int orderId;
  final String customerEmail;
  final String status;

  RecentOrder({
    required this.orderId,
    required this.customerEmail,
    required this.status,
  });

  factory RecentOrder.fromJson(Map<String, dynamic> json) {
    return RecentOrder(
      orderId: json['orderId'] ?? 0,
      customerEmail: json['customerEmail'] ?? '',
      status: json['status'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'orderId': orderId, 'customerEmail': customerEmail, 'status': status};
  }

  String get statusDisplayName {
    switch (status.toUpperCase()) {
      case 'PENDING':
        return 'Pending';
      case 'SHIPPED':
        return 'Shipped';
      case 'DELIVERED':
        return 'Delivered';
      case 'CANCELLED':
        return 'Cancelled';
      default:
        return status;
    }
  }

  String get orderIdDisplay => '#$orderId';
}
