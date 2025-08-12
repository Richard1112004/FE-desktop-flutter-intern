class Payment {
  final int id;
  final int installmentPlanId;
  final double amount;
  final String dueDate;
  final String? paidDate;
  final String status;

  Payment({
    required this.id,
    required this.installmentPlanId,
    required this.amount,
    required this.dueDate,
    this.paidDate,
    required this.status,
  });

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      id: json['id'],
      installmentPlanId: json['installmentPlan']['id'],
      amount: json['amount'].toDouble(),
      dueDate: json['dueDate'],
      paidDate: json['paidDate'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'installmentPlanId': installmentPlanId,
      'amount': amount,
      'dueDate': dueDate,
      'paidDate': paidDate,
      'status': status,
    };
  }

  @override
  String toString() {
    return 'Payment{id: $id, installmentPlanId: $installmentPlanId, amount: $amount, dueDate: $dueDate, paidDate: $paidDate, status: $status}';
  }

  String get formattedAmount => '\$${amount.toStringAsFixed(2)}';

  bool get isPaid => status.toUpperCase() == 'PAID';
  bool get isPending => status.toUpperCase() == 'PENDING';
  bool get isOverdue => status.toUpperCase() == 'OVERDUE';
}
