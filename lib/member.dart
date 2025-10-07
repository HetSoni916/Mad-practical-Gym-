class Member {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String membershipPlan;
  final DateTime joinDate;
  int attendance;

  Member({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.membershipPlan,
    required this.joinDate,
    this.attendance = 0,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'phone': phone,
    'membershipPlan': membershipPlan,
    'joinDate': joinDate.toIso8601String(),
    'attendance': attendance,
  };

  factory Member.fromJson(Map<String, dynamic> json) => Member(
    id: json['id'],
    name: json['name'],
    email: json['email'],
    phone: json['phone'],
    membershipPlan: json['membershipPlan'],
    joinDate: DateTime.parse(json['joinDate']),
    attendance: json['attendance'] ?? 0,
  );
}