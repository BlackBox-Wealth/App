import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

part 'domain_models.freezed.dart';
part 'domain_models.g.dart';

// ==================== User & Authentication ====================

@freezed
abstract class User with _$User {
  const factory User({
    required String id,
    required String phoneNumber,
    required String email,
    required String fullName,
    required String username,
    required String avatar,
    required KycStatus kycStatus,
    required DateTime createdAt,
    required bool isKycVerified,
    required bool isBiometricEnabled,
    required bool isSimBinding,
    required UserMode userMode, // retail or corporate
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

enum UserMode { retail, corporate, nri, soleProprietor }

@freezed
abstract class KycStatus with _$KycStatus {
  const factory KycStatus({
    required String status, // pending, inprogress, completed, rejected
    required DateTime lastUpdated,
    required String? verificationDocument,
  }) = _KycStatus;

  factory KycStatus.fromJson(Map<String, dynamic> json) =>
      _$KycStatusFromJson(json);
}

@freezed
abstract class UserProfile with _$UserProfile {
  const factory UserProfile({
    required String userId,
    required String phoneNumber,
    required String email,
    required String fullName,
    required String? panNumber,
    required String? aadharNumber,
    required String? address,
    required String? city,
    required String? state,
    required String? pinCode,
    required String? dateOfBirth,
    required String? gender,
    required String? occupation,
    required String? annualIncome,
    required String? riskProfile,
    required bool consentProvided,
    required bool aiUsageConsent,
    required DateTime lastUpdated,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);
}

// ==================== Accounts ====================

@freezed
abstract class BankAccount with _$BankAccount {
  const factory BankAccount({
    required String id,
    required String accountNumber,
    required String accountType, // savings, current, salary, fd, rd, nre, nro
    required String bankName,
    required String bankIconUrl,
    required String branch,
    required double availableBalance,
    required double ledgerBalance,
    required DateTime lastUpdated,
    required String status,
    required bool isLinked,
    required String currency,
    required String? linkedMobileNumber,
    required String? accountHolderName,
  }) = _BankAccount;

  factory BankAccount.fromJson(Map<String, dynamic> json) =>
      _$BankAccountFromJson(json);
}

@freezed
abstract class LinkedInstitution with _$LinkedInstitution {
  const factory LinkedInstitution({
    required String id,
    required String bankName,
    required String bankCode,
    required String bankIconUrl,
    required int linkedAccountsCount,
    required DateTime linkedDate,
    required bool isActive,
  }) = _LinkedInstitution;

  factory LinkedInstitution.fromJson(Map<String, dynamic> json) =>
      _$LinkedInstitutionFromJson(json);
}

@freezed
abstract class NetWorthSummary with _$NetWorthSummary {
  const factory NetWorthSummary({
    required double totalAssets,
    required double totalLiabilities,
    required double netWorth,
    required Map<String, double> assetBreakdown,
    required Map<String, double> liabilityBreakdown,
    required DateTime calculatedAt,
    required List<NetWorthTrend> trend,
  }) = _NetWorthSummary;

  factory NetWorthSummary.fromJson(Map<String, dynamic> json) =>
      _$NetWorthSummaryFromJson(json);
}

@freezed
abstract class NetWorthTrend with _$NetWorthTrend {
  const factory NetWorthTrend({required DateTime date, required double value}) =
      _NetWorthTrend;

  factory NetWorthTrend.fromJson(Map<String, dynamic> json) =>
      _$NetWorthTrendFromJson(json);
}

// ==================== Transactions ====================

@freezed
abstract class Transaction with _$Transaction {
  const factory Transaction({
    required String id,
    required String accountId,
    required String type, // debit, credit
    required String
    category, // salary, transfer, bill, shopping, atm, investment, sip, emi, food
    required double amount,
    required String currency,
    required String description,
    required String status, // completed, pending, failed, reversed
    required DateTime transactionDate,
    required String? beneficiary,
    required String? referenceNumber,
    required bool isFlagged, // fraud flag
    required String? flagReason,
    required double? riskScore,
  }) = _Transaction;

  factory Transaction.fromJson(Map<String, dynamic> json) =>
      _$TransactionFromJson(json);
}

@freezed
abstract class TransactionReceipt with _$TransactionReceipt {
  const factory TransactionReceipt({
    required String id,
    required String transactionId,
    required String fromAccount,
    required String toAccount,
    required double amount,
    required String status,
    required DateTime timestamp,
    required String? utrNumber,
    required String? receiptUrl,
  }) = _TransactionReceipt;

  factory TransactionReceipt.fromJson(Map<String, dynamic> json) =>
      _$TransactionReceiptFromJson(json);
}

@freezed
abstract class Beneficiary with _$Beneficiary {
  const factory Beneficiary({
    required String id,
    required String name,
    required String accountNumber,
    required String ifscCode,
    required String bankName,
    required String accountType,
    required DateTime addedDate,
    required DateTime? coolingPeriodEndDate,
    required bool isVerified,
    required bool isOwnAccount,
  }) = _Beneficiary;

  factory Beneficiary.fromJson(Map<String, dynamic> json) =>
      _$BeneficiaryFromJson(json);
}

// ==================== Cards ====================

@freezed
abstract class Card with _$Card {
  const factory Card({
    required String id,
    required String cardNumber,
    required String cardType, // debit, credit, virtual
    required String cardBrand, // visa, mastercard, rupay
    required String holderName,
    required String expiryMonth,
    required String expiryYear,
    required String status, // active, hotlisted, frozen, expired, blocked
    required bool internationalEnabled,
    required bool atmEnabled,
    required bool posEnabled,
    required bool ecommerceEnabled,
    required double monthlyLimit,
    required double usedLimit,
    required DateTime issuedDate,
    required String? cvv,
  }) = _Card;

  factory Card.fromJson(Map<String, dynamic> json) => _$CardFromJson(json);
}

// ==================== Deposits ====================

@freezed
abstract class Deposit with _$Deposit {
  const factory Deposit({
    required String id,
    required String depositType, // fd, rd
    required double principalAmount,
    required double currentAmount,
    required double interestRate,
    required int tenureMonths,
    required DateTime startDate,
    required DateTime maturityDate,
    required String status, // active, matured, closed
    required bool autoDematOnMaturity,
    required String sourceAccountId,
    required String? standingInstructionId,
  }) = _Deposit;

  factory Deposit.fromJson(Map<String, dynamic> json) =>
      _$DepositFromJson(json);
}

// ==================== Investments & Portfolio ====================

@freezed
abstract class Portfolio with _$Portfolio {
  const factory Portfolio({
    required String id,
    required String userId,
    required double totalInvested,
    required double currentValue,
    required double gainLoss,
    required double gainLossPercentage,
    required List<Holding> holdings,
    required List<SipPlan> sipPlans,
    required String riskProfile, // conservative, moderate, aggressive
    required DateTime lastRebalanceDate,
  }) = _Portfolio;

  factory Portfolio.fromJson(Map<String, dynamic> json) =>
      _$PortfolioFromJson(json);
}

@freezed
abstract class Holding with _$Holding {
  const factory Holding({
    required String id,
    required String type, // stock, mutual_fund, bond, gold, etf
    required String symbol,
    required String name,
    required double quantity,
    required double currentPrice,
    required double investmentValue,
    required double currentValue,
    required double gainLoss,
    required double gainLossPercentage,
    required String sector,
    required DateTime purchaseDate,
  }) = _Holding;

  factory Holding.fromJson(Map<String, dynamic> json) =>
      _$HoldingFromJson(json);
}

@freezed
abstract class SipPlan with _$SipPlan {
  const factory SipPlan({
    required String id,
    required String fundName,
    required double monthlyAmount,
    required DateTime startDate,
    required DateTime? endDate,
    required int monthsCompleted,
    required int totalMonths,
    required String status, // active, paused, completed, cancelled
    required double totalInvested,
    required double currentValue,
  }) = _SipPlan;

  factory SipPlan.fromJson(Map<String, dynamic> json) =>
      _$SipPlanFromJson(json);
}

// ==================== Goals ====================

@freezed
abstract class Goal with _$Goal {
  const factory Goal({
    required String id,
    required String title,
    required String
    category, // education, retirement, house, car, wedding, emergency, other
    required double targetAmount,
    required double savedAmount,
    required DateTime targetDate,
    required DateTime createdDate,
    required String status, // ongoing, achieved, abandoned
    required double? suggestedMonthlySavings,
    required double? successProbability,
  }) = _Goal;

  factory Goal.fromJson(Map<String, dynamic> json) => _$GoalFromJson(json);
}

// ==================== Assets & Liabilities ====================

@freezed
abstract class Asset with _$Asset {
  const factory Asset({
    required String id,
    required String type, // property, vehicle, gold, cash, securities
    required String name,
    required String description,
    required double currentValue,
    required DateTime valuationDate,
    required List<AssetValuation> valuationHistory,
    required String? documentUrl,
  }) = _Asset;

  factory Asset.fromJson(Map<String, dynamic> json) => _$AssetFromJson(json);
}

@freezed
abstract class AssetValuation with _$AssetValuation {
  const factory AssetValuation({
    required double value,
    required DateTime date,
  }) = _AssetValuation;

  factory AssetValuation.fromJson(Map<String, dynamic> json) =>
      _$AssetValuationFromJson(json);
}

@freezed
abstract class Liability with _$Liability {
  const factory Liability({
    required String id,
    required String
    type, // education_loan, home_loan, credit_card, personal_loan, vehicle_loan
    required String lenderName,
    required double principalAmount,
    required double outstandingAmount,
    required double monthlyEmi,
    required double interestRate,
    required DateTime startDate,
    required DateTime maturityDate,
    required int remainingMonths,
    required String status, // active, paid, defaulted
  }) = _Liability;

  factory Liability.fromJson(Map<String, dynamic> json) =>
      _$LiabilityFromJson(json);
}

// ==================== Market & Stocks ====================

@freezed
abstract class MarketSnapshot with _$MarketSnapshot {
  const factory MarketSnapshot({
    required String sensexValue,
    required double sensexChange,
    required double sensexChangePercent,
    required String niftyValue,
    required double niftyChange,
    required double niftyChangePercent,
    required String bankNiftyValue,
    required double bankNiftyChange,
    required double bankNiftyChangePercent,
    required DateTime timestamp,
    required List<IndexData> sectorIndices,
  }) = _MarketSnapshot;

  factory MarketSnapshot.fromJson(Map<String, dynamic> json) =>
      _$MarketSnapshotFromJson(json);
}

@freezed
abstract class IndexData with _$IndexData {
  const factory IndexData({
    required String name,
    required double value,
    required double change,
    required double changePercent,
  }) = _IndexData;

  factory IndexData.fromJson(Map<String, dynamic> json) =>
      _$IndexDataFromJson(json);
}

@freezed
abstract class StockAnalysis with _$StockAnalysis {
  const factory StockAnalysis({
    required String symbol,
    required String companyName,
    required double currentPrice,
    required double priceChange,
    required double priceChangePercent,
    required double pe,
    required double pb,
    required double marketCap,
    required String sector,
    required String industry,
    required String sentiment, // bullish, neutral, bearish
    required List<StockPricePoint> priceHistory,
    required List<String> topNews,
    required String recommendation, // buy, hold, sell, review
    required String explainableReason,
    required bool isFitForProfile,
  }) = _StockAnalysis;

  factory StockAnalysis.fromJson(Map<String, dynamic> json) =>
      _$StockAnalysisFromJson(json);
}

@freezed
abstract class StockPricePoint with _$StockPricePoint {
  const factory StockPricePoint({
    required DateTime date,
    required double price,
    required double open,
    required double high,
    required double low,
    required int volume,
  }) = _StockPricePoint;

  factory StockPricePoint.fromJson(Map<String, dynamic> json) =>
      _$StockPricePointFromJson(json);
}

@freezed
abstract class MarketTrend with _$MarketTrend {
  const factory MarketTrend({
    required String title,
    required String description,
    required String category, // inflation, rates, gold, sector, geopolitical
    required String sentiment, // positive, negative, neutral
    required String recommendation, // safer, growth, balanced, taxefficient
    required double impactScore,
    required DateTime date,
    required String? source,
  }) = _MarketTrend;

  factory MarketTrend.fromJson(Map<String, dynamic> json) =>
      _$MarketTrendFromJson(json);
}

// ==================== AI Insights & Recommendations ====================

@freezed
abstract class Insight with _$Insight {
  const factory Insight({
    required String id,
    required String title,
    required String description,
    required String category, // spending, savings, investment, tax, goal, debt
    required double confidence,
    required String actionable,
    required String? explanation,
    required Map<String, dynamic> metadata,
    required DateTime generatedAt,
  }) = _Insight;

  factory Insight.fromJson(Map<String, dynamic> json) =>
      _$InsightFromJson(json);
}

@freezed
abstract class Recommendation with _$Recommendation {
  const factory Recommendation({
    required String id,
    required String title,
    required String
    category, // savings, sip, td, tax, investment, spending, goal
    required String summary,
    required double confidence,
    required String expectedBenefit,
    required String associatedRisk,
    required String actionCta,
    required String? detailedExplanation,
    required bool isPushable,
    required DateTime createdAt,
    required DateTime? expiryAt,
  }) = _Recommendation;

  factory Recommendation.fromJson(Map<String, dynamic> json) =>
      _$RecommendationFromJson(json);
}

@freezed
abstract class SpendingAnalysis with _$SpendingAnalysis {
  const factory SpendingAnalysis({
    required double currentMonthTotal,
    required double previousMonthTotal,
    required double changePercent,
    required Map<String, double> categoryBreakdown,
    required List<String> topCategories,
    required List<RecurringTransaction> recurringTransactions,
    required List<AnomalyFlag> anomalies,
  }) = _SpendingAnalysis;

  factory SpendingAnalysis.fromJson(Map<String, dynamic> json) =>
      _$SpendingAnalysisFromJson(json);
}

@freezed
abstract class RecurringTransaction with _$RecurringTransaction {
  const factory RecurringTransaction({
    required String name,
    required double monthlyAmount,
    required String category,
    required int monthsDetected,
  }) = _RecurringTransaction;

  factory RecurringTransaction.fromJson(Map<String, dynamic> json) =>
      _$RecurringTransactionFromJson(json);
}

@freezed
abstract class AnomalyFlag with _$AnomalyFlag {
  const factory AnomalyFlag({
    required String description,
    required String
    type, // overspend, unusual_time, unusual_amount, unusual_category
    required double severity, // 0.0 to 1.0
  }) = _AnomalyFlag;

  factory AnomalyFlag.fromJson(Map<String, dynamic> json) =>
      _$AnomalyFlagFromJson(json);
}

// ==================== Risk & Security ====================

@freezed
abstract class RiskAssessment with _$RiskAssessment {
  const factory RiskAssessment({
    required String id,
    required String
    action, // transfer, beneficiary_add, sip, fd_close, card_change
    required double riskScore, // 0.0 to 1.0
    required String riskLevel, // LOW, MEDIUM, HIGH, CRITICAL
    required List<String> riskFactors,
    required String humanReadableReason,
    required String recommendedAction, // allow, warn, step_up, block
    required DateTime assessedAt,
  }) = _RiskAssessment;

  factory RiskAssessment.fromJson(Map<String, dynamic> json) =>
      _$RiskAssessmentFromJson(json);
}

@freezed
abstract class TrustedDevice with _$TrustedDevice {
  const factory TrustedDevice({
    required String id,
    required String deviceId,
    required String deviceName,
    required String deviceType, // android, ios, web
    required DateTime registeredDate,
    required DateTime lastUsedDate,
    required bool isTrusted,
    required bool isCurrentDevice,
  }) = _TrustedDevice;

  factory TrustedDevice.fromJson(Map<String, dynamic> json) =>
      _$TrustedDeviceFromJson(json);
}

@freezed
abstract class SecurityEvent with _$SecurityEvent {
  const factory SecurityEvent({
    required String id,
    required String
    type, // login, logout, failed_login, otp_retry, risk_block, device_change, fraud_flag
    required String description,
    required String severity, // info, warning, critical
    required DateTime timestamp,
    required String? deviceId,
    required String? ipAddress,
    required String? location,
  }) = _SecurityEvent;

  factory SecurityEvent.fromJson(Map<String, dynamic> json) =>
      _$SecurityEventFromJson(json);
}

@freezed
abstract class OtpAttempt with _$OtpAttempt {
  const factory OtpAttempt({
    required String id,
    required String purpose, // login, transaction, verification
    required int attemptsRemaining,
    required DateTime lastAttemptTime,
    required bool isBlocked,
    required DateTime? unblockTime,
  }) = _OtpAttempt;

  factory OtpAttempt.fromJson(Map<String, dynamic> json) =>
      _$OtpAttemptFromJson(json);
}

@freezed
abstract class FraudAlert with _$FraudAlert {
  const factory FraudAlert({
    required String id,
    required String type, // behavioral, velocity, amount, device, sim
    required String title,
    required String description,
    required String severity, // low, medium, high, critical
    required DateTime createdAt,
    required bool isAcknowledged,
    required String? actionTaken,
  }) = _FraudAlert;

  factory FraudAlert.fromJson(Map<String, dynamic> json) =>
      _$FraudAlertFromJson(json);
}

// ==================== Notifications ====================

@freezed
abstract class Notification with _$Notification {
  const factory Notification({
    required String id,
    required String type, // transaction, security, market, goal, sip, deposit
    required String title,
    required String body,
    required String? deeplink,
    required DateTime createdAt,
    required bool isRead,
    required String priority, // low, medium, high, critical
  }) = _Notification;

  factory Notification.fromJson(Map<String, dynamic> json) =>
      _$NotificationFromJson(json);
}

// ==================== Tax ====================

@freezed
abstract class TaxSummary with _$TaxSummary {
  const factory TaxSummary({
    required double totalIncome,
    required double taxableIncome,
    required double estimatedTax,
    required List<TaxSavingOpportunity> opportunities,
    required List<String> documents,
    required DateTime calculatedAt,
  }) = _TaxSummary;

  factory TaxSummary.fromJson(Map<String, dynamic> json) =>
      _$TaxSummaryFromJson(json);
}

@freezed
abstract class TaxSavingOpportunity with _$TaxSavingOpportunity {
  const factory TaxSavingOpportunity({
    required String name,
    required double potentialSavings,
    required String description,
    required String section, // 80C, 80D, etc.
  }) = _TaxSavingOpportunity;

  factory TaxSavingOpportunity.fromJson(Map<String, dynamic> json) =>
      _$TaxSavingOpportunityFromJson(json);
}

// ==================== Chat & Support ====================

@freezed
abstract class ChatMessage with _$ChatMessage {
  const factory ChatMessage({
    required String id,
    required String sessionId,
    required String text,
    required String role, // user, assistant
    required DateTime timestamp,
    required String? sourceReferences,
    required bool isSensitiveDataMasked,
  }) = _ChatMessage;

  factory ChatMessage.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageFromJson(json);
}

@freezed
abstract class SupportTicket with _$SupportTicket {
  const factory SupportTicket({
    required String id,
    required String title,
    required String description,
    required String
    category, // transaction, card, technical, complaint, grievance
    required String priority, // low, medium, high, urgent
    required String status, // open, in_progress, resolved, closed, reopen
    required DateTime createdAt,
    required DateTime? updatedAt,
    required String? resolution,
    required List<String> attachments,
  }) = _SupportTicket;

  factory SupportTicket.fromJson(Map<String, dynamic> json) =>
      _$SupportTicketFromJson(json);
}

// ==================== Corporate Features ====================

@freezed
abstract class CorporateProfile with _$CorporateProfile {
  const factory CorporateProfile({
    required String id,
    required String companyName,
    required String cin,
    required String gstNumber,
    required String industry,
    required double annualRevenue,
    required int employeeCount,
    required DateTime registrationDate,
  }) = _CorporateProfile;

  factory CorporateProfile.fromJson(Map<String, dynamic> json) =>
      _$CorporateProfileFromJson(json);
}

@freezed
abstract class CorporateCashFlowSummary with _$CorporateCashFlowSummary {
  const factory CorporateCashFlowSummary({
    required double monthlyInflow,
    required double monthlyOutflow,
    required double netCashFlow,
    required double projectedCashflow,
    required DateTime calculatedAt,
  }) = _CorporateCashFlowSummary;

  factory CorporateCashFlowSummary.fromJson(Map<String, dynamic> json) =>
      _$CorporateCashFlowSummaryFromJson(json);
}

@freezed
abstract class TeamMember with _$TeamMember {
  const factory TeamMember({
    required String id,
    required String name,
    required String email,
    required String role, // admin, approver, viewer
    required List<String> permissions,
    required DateTime addedDate,
    required bool isActive,
  }) = _TeamMember;

  factory TeamMember.fromJson(Map<String, dynamic> json) =>
      _$TeamMemberFromJson(json);
}
