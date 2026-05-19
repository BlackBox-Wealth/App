import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/errors/failures.dart';
import '../models/domain_models.dart';

// ==================== Auth Repository ====================

abstract class AuthRepository {
  Future<Either<Failure, User>> loginWithPhone(String phoneNumber);
  Future<Either<Failure, bool>> verifyOtp(String otp, String sessionId);
  Future<Either<Failure, bool>> setupMpin(String mpin);
  Future<Either<Failure, bool>> verifyMpin(String mpin);
  Future<Either<Failure, bool>> loginWithBiometric();
  Future<Either<Failure, User>> getCurrentUser();
  Future<Either<Failure, void>> logout();
  Future<Either<Failure, bool>> registerBiometric();
  Future<Either<Failure, bool>> verifyNewDevice(String deviceId);
  Future<Either<Failure, String>> generateOtp(String purpose);
}

// ==================== Accounts Repository ====================

abstract class AccountsRepository {
  Future<Either<Failure, List<BankAccount>>> getAllAccounts();
  Future<Either<Failure, BankAccount>> getAccountDetails(String accountId);
  Future<Either<Failure, void>> linkAccount(String bankCode);
  Future<Either<Failure, List<LinkedInstitution>>> getLinkedInstitutions();
  Future<Either<Failure, NetWorthSummary>> getNetWorth();
  Future<Either<Failure, List<Transaction>>> getAccountStatements(
    String accountId, {
    required DateTime startDate,
    required DateTime endDate,
  });
}

// ==================== Transactions Repository ====================

abstract class TransactionsRepository {
  Future<Either<Failure, List<Transaction>>> getTransactionHistory({
    String? accountId,
    String? category,
    DateTime? fromDate,
    DateTime? toDate,
    int limit,
  });
  Future<Either<Failure, Transaction>> getTransactionDetails(String id);
  Future<Either<Failure, TransactionReceipt>> performTransfer(
    String fromAccountId,
    String toAccountId,
    double amount,
    String description,
  );
  Future<Either<Failure, RiskAssessment>> checkRiskForTransfer(
    String fromAccountId,
    String toAccountId,
    double amount,
  );
  Future<Either<Failure, List<Beneficiary>>> getBeneficiaries();
  Future<Either<Failure, Beneficiary>> addBeneficiary(
    String accountNumber,
    String ifscCode,
    String accountHolderName,
  );
  Future<Either<Failure, void>> removeBeneficiary(String id);
  Future<Either<Failure, bool>> verifyBeneficiary(String id);
}

// ==================== Cards Repository ====================

abstract class CardsRepository {
  Future<Either<Failure, List<Card>>> getAllCards();
  Future<Either<Failure, Card>> getCardDetails(String cardId);
  Future<Either<Failure, void>> blockCard(String cardId);
  Future<Either<Failure, void>> unblockCard(String cardId);
  Future<Either<Failure, void>> toggleInternationalUsage(
    String cardId,
    bool enabled,
  );
  Future<Either<Failure, void>> toggleATMUsage(String cardId, bool enabled);
  Future<Either<Failure, void>> togglePOSUsage(String cardId, bool enabled);
  Future<Either<Failure, void>> toggleEcommerceUsage(
    String cardId,
    bool enabled,
  );
  Future<Either<Failure, void>> setCardLimits(String cardId, double limit);
  Future<Either<Failure, List<Transaction>>> getCardTransactions(String cardId);
  Future<Either<Failure, Card>> applyForCard(Map<String, dynamic> details);
}

// ==================== Deposits Repository ====================

abstract class DepositsRepository {
  Future<Either<Failure, List<Deposit>>> getAllDeposits();
  Future<Either<Failure, Deposit>> getDepositDetails(String depositId);
  Future<Either<Failure, Deposit>> createFixedDeposit(
    String accountId,
    double amount,
    int tenureMonths,
    double rateOfInterest,
  );
  Future<Either<Failure, Deposit>> createRecurringDeposit(
    String accountId,
    double monthlyAmount,
    int tenureMonths,
    double rateOfInterest,
  );
  Future<Either<Failure, void>> closeDeposit(String depositId);
  Future<Either<Failure, double>> calculateMaturityAmount(
    double principal,
    double rate,
    int months,
  );
}

// ==================== Portfolio Repository ====================

abstract class PortfolioRepository {
  Future<Either<Failure, Portfolio>> getPortfolio();
  Future<Either<Failure, List<Holding>>> getHoldings();
  Future<Either<Failure, List<SipPlan>>> getSipPlans();
  Future<Either<Failure, Holding>> getHoldingDetails(String holdingId);
  Future<Either<Failure, void>> createSip(
    String fundName,
    double monthlyAmount,
    DateTime startDate,
  );
  Future<Either<Failure, void>> modifySip(String sipId, double newAmount);
  Future<Either<Failure, void>> pauseSip(String sipId);
  Future<Either<Failure, void>> resumeSip(String sipId);
  Future<Either<Failure, void>> cancelSip(String sipId);
  Future<Either<Failure, RiskAssessment>> checkRebalanceRisk();
}

// ==================== Goals Repository ====================

abstract class GoalsRepository {
  Future<Either<Failure, List<Goal>>> getAllGoals();
  Future<Either<Failure, Goal>> getGoalDetails(String goalId);
  Future<Either<Failure, Goal>> createGoal(
    String title,
    String category,
    double targetAmount,
    DateTime targetDate,
  );
  Future<Either<Failure, void>> updateGoal(String goalId, Goal updatedGoal);
  Future<Either<Failure, void>> deleteGoal(String goalId);
  Future<Either<Failure, Map<String, dynamic>>> getWhatIfSimulation(
    String goalId,
    double monthlyInvestment,
  );
}

// ==================== Insights Repository ====================

abstract class InsightsRepository {
  Future<Either<Failure, List<Insight>>> getInsights();
  Future<Either<Failure, List<Recommendation>>> getRecommendations();
  Future<Either<Failure, SpendingAnalysis>> getSpendingAnalysis();
  Future<Either<Failure, String>> explainRecommendation(
    String recommendationId,
  );
  Future<Either<Failure, Insight>> getInsightDetails(String insightId);
}

// ==================== Markets Repository ====================

abstract class MarketsRepository {
  Future<Either<Failure, MarketSnapshot>> getMarketSnapshot();
  Future<Either<Failure, List<MarketTrend>>> getTrends();
  Future<Either<Failure, MarketTrend>> getTrendDetails(String trendId);
  Future<Either<Failure, List<MarketTrend>>> getTrendsByCategory(
    String category,
  );
}

// ==================== Stock Repository ====================

abstract class StockRepository {
  Future<Either<Failure, StockAnalysis>> getStockAnalysis(String symbol);
  Future<Either<Failure, List<StockAnalysis>>> searchStocks(String query);
  Future<Either<Failure, List<StockAnalysis>>> getWatchlist();
  Future<Either<Failure, void>> addToWatchlist(String symbol);
  Future<Either<Failure, void>> removeFromWatchlist(String symbol);
}

// ==================== Assets Repository ====================

abstract class AssetsRepository {
  Future<Either<Failure, List<Asset>>> getAllAssets();
  Future<Either<Failure, Asset>> getAssetDetails(String assetId);
  Future<Either<Failure, Asset>> createAsset(
    String type,
    String name,
    double value,
  );
  Future<Either<Failure, void>> updateAssetValue(
    String assetId,
    double newValue,
  );
  Future<Either<Failure, void>> deleteAsset(String assetId);

  Future<Either<Failure, List<Liability>>> getAllLiabilities();
  Future<Either<Failure, Liability>> getLiabilityDetails(String liabilityId);
  Future<Either<Failure, Liability>> createLiability(
    String type,
    String lenderName,
    double amount,
  );
  Future<Either<Failure, void>> updateLiability(
    String liabilityId,
    Liability updated,
  );
  Future<Either<Failure, void>> deleteLiability(String liabilityId);
}

// ==================== Tax Repository ====================

abstract class TaxRepository {
  Future<Either<Failure, TaxSummary>> getTaxSummary();
  Future<Either<Failure, List<TaxSavingOpportunity>>>
  getTaxSavingOpportunities();
  Future<Either<Failure, String>> downloadTaxReport();
}

// ==================== Credit Repository ====================

abstract class CreditRepository {
  Future<Either<Failure, dynamic>> getCreditScore();
}

// ==================== Risk Repository ====================

abstract class RiskRepository {
  Future<Either<Failure, dynamic>> getRiskSummary();
}

// ==================== Agents Repository ====================

abstract class AgentsRepository {
  Future<Either<Failure, dynamic>> chatWithAdvisor(
    Map<String, dynamic> request,
  );
  Future<Either<Failure, dynamic>> chatWithTeacher(
    Map<String, dynamic> request,
  );
}

// ==================== Security Repository ====================

abstract class SecurityRepository {
  Future<Either<Failure, double>> getSecurityScore();
  Future<Either<Failure, List<SecurityEvent>>> getSecurityEvents();
  Future<Either<Failure, List<TrustedDevice>>> getTrustedDevices();
  Future<Either<Failure, TrustedDevice>> registerTrustedDevice(String deviceId);
  Future<Either<Failure, void>> removeTrustedDevice(String deviceId);
  Future<Either<Failure, RiskAssessment>> assessRisk(
    String action,
    Map<String, dynamic> parameters,
  );
  Future<Either<Failure, void>> reportFraud(String description);
  Future<Either<Failure, List<FraudAlert>>> getFraudAlerts();
}

// ==================== Notifications Repository ====================

abstract class NotificationsRepository {
  Future<Either<Failure, List<Notification>>> getNotifications();
  Future<Either<Failure, void>> markAsRead(String notificationId);
  Future<Either<Failure, void>> updatePreferences(
    Map<String, bool> preferences,
  );
}

// ==================== Profile Repository ====================

abstract class ProfileRepository {
  Future<Either<Failure, UserProfile>> getUserProfile();
  Future<Either<Failure, void>> updateUserProfile(UserProfile profile);
  Future<Either<Failure, void>> changePassword(
    String oldPassword,
    String newPassword,
  );
  Future<Either<Failure, void>> changeMpin(String oldMpin, String newMpin);
  Future<Either<Failure, void>> updateLanguage(String language);
  Future<Either<Failure, void>> updateTheme(String theme);
}

// ==================== Support Repository ====================

abstract class SupportRepository {
  Future<Either<Failure, List<SupportTicket>>> getTickets();
  Future<Either<Failure, SupportTicket>> getTicketDetails(String ticketId);
  Future<Either<Failure, SupportTicket>> createTicket(
    String title,
    String description,
    String category,
  );
  Future<Either<Failure, void>> updateTicket(String ticketId, String update);
  Future<Either<Failure, void>> closeTicket(String ticketId);
}

// ==================== Assistant Repository ====================

abstract class AssistantRepository {
  Future<Either<Failure, ChatMessage>> sendMessage(
    String message,
    String sessionId,
  );
  Future<Either<Failure, List<ChatMessage>>> getConversation(String sessionId);
  Future<Either<Failure, String>> createNewSession();
}

// ==================== Corporate Repository ====================

abstract class CorporateRepository {
  Future<Either<Failure, CorporateProfile>> getProfile();
  Future<Either<Failure, CorporateCashFlowSummary>> getCashFlowSummary();
  Future<Either<Failure, List<TeamMember>>> getTeamMembers();
  Future<Either<Failure, void>> addTeamMember(
    String email,
    String role,
    List<String> permissions,
  );
  Future<Either<Failure, void>> updateTeamMemberRole(
    String memberId,
    String role,
  );
  Future<Either<Failure, void>> removeTeamMember(String memberId);
}

// ==================== Either class ====================

/// Simple Either implementation for Result handling
abstract class Either<L, R> {
  T fold<T>(T Function(L) onLeft, T Function(R) onRight);
}

class Left<L, R> extends Either<L, R> {
  final L value;
  Left(this.value);

  @override
  T fold<T>(T Function(L) onLeft, T Function(R) onRight) => onLeft(value);
}

class Right<L, R> extends Either<L, R> {
  final R value;
  Right(this.value);

  @override
  T fold<T>(T Function(L) onLeft, T Function(R) onRight) => onRight(value);
}
