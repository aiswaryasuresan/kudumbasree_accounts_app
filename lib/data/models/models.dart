import 'dart:convert';

class Member {
  final String id;
  final String name;
  final String phone;
  final String joinDate;
  final String address;
  final String group;

  Member({
    required this.id,
    required this.name,
    required this.phone,
    required this.joinDate,
    required this.address,
    required this.group,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'joinDate': joinDate,
      'address': address,
      'group': group,
    };
  }

  factory Member.fromMap(Map<String, dynamic> map) {
    return Member(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      joinDate: map['joinDate'] ?? '',
      address: map['address'] ?? '',
      group: map['group'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory Member.fromJson(String source) => Member.fromMap(json.decode(source));
}

class SavingsRecord {
  final String id;
  final String memberId;
  final String memberName;
  final double amount;
  final String date;
  final String paymentMode; // Cash, Bank, UPI
  final String notes;

  SavingsRecord({
    required this.id,
    required this.memberId,
    required this.memberName,
    required this.amount,
    required this.date,
    required this.paymentMode,
    required this.notes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'memberId': memberId,
      'memberName': memberName,
      'amount': amount,
      'date': date,
      'paymentMode': paymentMode,
      'notes': notes,
    };
  }

  factory SavingsRecord.fromMap(Map<String, dynamic> map) {
    return SavingsRecord(
      id: map['id'] ?? '',
      memberId: map['memberId'] ?? '',
      memberName: map['memberName'] ?? '',
      amount: (map['amount'] as num?)?.toDouble() ?? 0.0,
      date: map['date'] ?? '',
      paymentMode: map['paymentMode'] ?? '',
      notes: map['notes'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory SavingsRecord.fromJson(String source) => SavingsRecord.fromMap(json.decode(source));
}

class LoanRecord {
  final String id;
  final String memberId;
  final String memberName;
  final double loanAmount;
  final String date;
  final double interestRate;
  final String repaymentDate;
  final String notes;
  double remainingAmount;

  LoanRecord({
    required this.id,
    required this.memberId,
    required this.memberName,
    required this.loanAmount,
    required this.date,
    required this.interestRate,
    required this.repaymentDate,
    required this.notes,
    required this.remainingAmount,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'memberId': memberId,
      'memberName': memberName,
      'loanAmount': loanAmount,
      'date': date,
      'interestRate': interestRate,
      'repaymentDate': repaymentDate,
      'notes': notes,
      'remainingAmount': remainingAmount,
    };
  }

  factory LoanRecord.fromMap(Map<String, dynamic> map) {
    return LoanRecord(
      id: map['id'] ?? '',
      memberId: map['memberId'] ?? '',
      memberName: map['memberName'] ?? '',
      loanAmount: (map['loanAmount'] as num?)?.toDouble() ?? 0.0,
      date: map['date'] ?? '',
      interestRate: (map['interestRate'] as num?)?.toDouble() ?? 0.0,
      repaymentDate: map['repaymentDate'] ?? '',
      notes: map['notes'] ?? '',
      remainingAmount: (map['remainingAmount'] as num?)?.toDouble() ?? 0.0,
    );
  }

  String toJson() => json.encode(toMap());

  factory LoanRecord.fromJson(String source) => LoanRecord.fromMap(json.decode(source));
}

class AttendanceRecord {
  final String date; // dd/MM/yyyy or yyyy-MM
  final Map<String, bool> memberStatus; // memberId -> isPresent

  AttendanceRecord({
    required this.date,
    required this.memberStatus,
  });

  Map<String, dynamic> toMap() {
    return {
      'date': date,
      'memberStatus': memberStatus,
    };
  }

  factory AttendanceRecord.fromMap(Map<String, dynamic> map) {
    return AttendanceRecord(
      date: map['date'] ?? '',
      memberStatus: Map<String, bool>.from(map['memberStatus'] ?? {}),
    );
  }

  String toJson() => json.encode(toMap());

  factory AttendanceRecord.fromJson(String source) => AttendanceRecord.fromMap(json.decode(source));
}

class Reminder {
  final String id;
  final String title;
  final String memberName;
  final String type; // 'loanRepayment', 'meeting', 'bankDeposit'
  final double amount;
  final String date;
  final String description;

  Reminder({
    required this.id,
    required this.title,
    required this.memberName,
    required this.type,
    required this.amount,
    required this.date,
    required this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'memberName': memberName,
      'type': type,
      'amount': amount,
      'date': date,
      'description': description,
    };
  }

  factory Reminder.fromMap(Map<String, dynamic> map) {
    return Reminder(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      memberName: map['memberName'] ?? '',
      type: map['type'] ?? '',
      amount: (map['amount'] as num?)?.toDouble() ?? 0.0,
      date: map['date'] ?? '',
      description: map['description'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory Reminder.fromJson(String source) => Reminder.fromMap(json.decode(source));
}
