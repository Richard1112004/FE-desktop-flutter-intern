class CustomerByOrderId {
  final int orderId;
  final String status;
  final String customerName;
  final String customerEmail;
  final String customerPhone;
  final String shippingAddress;

  CustomerByOrderId({
    required this.orderId,
    required this.status,
    required this.customerName,
    required this.customerEmail,
    required this.customerPhone,
    required this.shippingAddress,
  });

  factory CustomerByOrderId.fromJson(Map<String, dynamic> json) {
    return CustomerByOrderId(
      orderId: json['orderId'] ?? 0,
      status: json['status'] ?? '',
      customerName: json['customerName'] ?? '',
      customerEmail: json['customerEmail'] ?? '',
      customerPhone: json['customerPhone'] ?? '',
      shippingAddress: json['shippingAddress'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'status': status,
      'customerName': customerName,
      'customerEmail': customerEmail,
      'customerPhone': customerPhone,
      'shippingAddress': shippingAddress,
    };
  }

  String get displayCustomerName {
    if (customerName.isNotEmpty) {
      return customerName;
    }
    return customerEmail.split('@')[0];
  }

  String get formattedPhone {
    if (customerPhone.isEmpty) {
      return 'No phone';
    }
    return customerPhone;
  }

  String get formattedAddress {
    if (shippingAddress.isEmpty || shippingAddress.trim() == ',') {
      return 'No address';
    }
    return shippingAddress;
  }

  bool get isPending {
    return status.toUpperCase() == 'PENDING';
  }

  bool get isShipped {
    return status.toUpperCase() == 'SHIPPED';
  }

  bool get isCancelled {
    return status.toUpperCase() == 'CANCELLED';
  }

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
}
