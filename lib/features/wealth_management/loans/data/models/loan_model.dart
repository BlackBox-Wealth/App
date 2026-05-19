import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/loan.dart';

// ignore_for_file: invalid_annotation_target
part 'loan_model.freezed.dart';
part 'loan_model.g.dart';

@freezed
abstract class LoanModel with _$LoanModel {
  const LoanModel._();

  const factory LoanModel({
    required String id,
    @JsonKey(name: 'loan_type') required String loanType,
    required double amount,
    @JsonKey(name: 'tenure_months') required int tenureMonths,
    required String purpose,
    required String status,
    @JsonKey(name: 'created_at') required String createdAt,
  }) = _LoanModel;

  factory LoanModel.fromJson(Map<String, dynamic> json) =>
      _$LoanModelFromJson(json);

  Loan toDomainEntity() => Loan(
        id: id,
        loanType: loanType,
        amount: amount,
        tenureMonths: tenureMonths,
        purpose: purpose,
        status: status,
        createdAt: createdAt,
      );
}
