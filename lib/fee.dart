class Fee {
  final String id;
  final String memberId;
  final double amount;
  final DateTime dueDate;
  final bool isPaid;
  final DateTime? paymentDate;

  Fee({
    required this.id,
    required this.memberId,
    required this.amount,
    required this.dueDate,
    this.isPaid = false,
    this.paymentDate,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'memberId': memberId,
    'amount': amount,
    'dueDate': dueDate.toIso8601String(),
    'isPaid': isPaid,
    'paymentDate': paymentDate?.toIso8601String(),
  };

  factory Fee.fromJson(Map<String, dynamic> json) => Fee(
    id: json['id'],
    memberId: json['memberId'],
    amount: json['amount'],
    dueDate: DateTime.parse(json['dueDate']),
    isPaid: json['isPaid'] ?? false,
    paymentDate: json['paymentDate'] != null ? DateTime.parse(json['paymentDate']) : null,
  );
}