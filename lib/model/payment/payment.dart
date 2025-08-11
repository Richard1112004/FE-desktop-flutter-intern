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
}
