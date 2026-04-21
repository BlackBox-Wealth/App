/// Domain entity for Account
class Account {
  final String id;
  final String userId;
  final String accountNumber;
  final String accountType; // 'savings', 'external', etc.
  final String bankName;
  final double balance;
  final String currency;
  final String status;
  final bool isExternal;
  final DateTime createdAt;

  const Account({
    required this.id,
    required this.userId,
    required this.accountNumber,
    required this.accountType,
    required this.bankName,
    required this.balance,
    required this.currency,
    required this.status,
    required this.isExternal,
    required this.createdAt,
  });

  Account copyWith({
    String? id,
    String? userId,
    String? accountNumber,
    String? accountType,
    String? bankName,
    double? balance,
    String? currency,
    String? status,
    bool? isExternal,
    DateTime? createdAt,
  }) {
    return Account(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      accountNumber: accountNumber ?? this.accountNumber,
      accountType: accountType ?? this.accountType,
      bankName: bankName ?? this.bankName,
      balance: balance ?? this.balance,
      currency: currency ?? this.currency,
      status: status ?? this.status,
      isExternal: isExternal ?? this.isExternal,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() =>
      'Account(id: $id, userId: $userId, accountNumber: $accountNumber, '
      'accountType: $accountType, bankName: $bankName, balance: $balance, '
      'currency: $currency, status: $status, isExternal: $isExternal, createdAt: $createdAt)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Account &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          userId == other.userId &&
          accountNumber == other.accountNumber &&
          accountType == other.accountType &&
          bankName == other.bankName &&
          balance == other.balance &&
          currency == other.currency &&
          status == other.status &&
          isExternal == other.isExternal &&
          createdAt == other.createdAt;

  @override
  int get hashCode =>
      id.hashCode ^
      userId.hashCode ^
      accountNumber.hashCode ^
      accountType.hashCode ^
      bankName.hashCode ^
      balance.hashCode ^
      currency.hashCode ^
      status.hashCode ^
      isExternal.hashCode ^
      createdAt.hashCode;
}
