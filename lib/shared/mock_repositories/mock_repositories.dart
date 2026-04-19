import 'dart:async';
import 'package:secure_wealth_guardian/core/errors/failures.dart';
import 'package:uuid/uuid.dart';
import '../../shared/repositories/repository_interfaces.dart';
import '../../shared/models/domain_models.dart';

const uuid = Uuid();

// ==================== Mock Auth Repository ====================

class MockAuthRepository implements AuthRepository {
  final secureStorage;

  MockAuthRepository(this.secureStorage);

  @override
  Future<Either<Failure, User>> loginWithPhone(String phoneNumber) async {
    await Future.delayed(Duration(seconds: 1));
    return Right(_createMockUser());
  }

  @override
  Future<Either<Failure, bool>> verifyOtp(String otp, String sessionId) async {
    await Future.delayed(Duration(milliseconds: 800));
    return Right(otp.length == 6);
  }

  @override
  Future<Either<Failure, bool>> setupMpin(String mpin) async {
    await Future.delayed(Duration(milliseconds: 500));
    return Right(mpin.length >= 4);
  }

  @override
  Future<Either<Failure, bool>> verifyMpin(String mpin) async {
    await Future.delayed(Duration(milliseconds: 500));
    return Right(true);
  }

  @override
  Future<Either<Failure, bool>> loginWithBiometric() async {
    await Future.delayed(Duration(seconds: 1));
    return Right(true);
  }

  @override
  Future<Either<Failure, User>> getCurrentUser() async {
    await Future.delayed(Duration(milliseconds: 200));
    return Right(_createMockUser());
  }

  @override
  Future<Either<Failure, void>> logout() async {
    await Future.delayed(Duration(milliseconds: 300));
    return Right(null);
  }

  @override
  Future<Either<Failure, bool>> registerBiometric() async {
    await Future.delayed(Duration(milliseconds: 500));
    return Right(true);
  }

  @override
  Future<Either<Failure, bool>> verifyNewDevice(String deviceId) async {
    await Future.delayed(Duration(seconds: 1));
    return Right(true);
  }

  @override
  Future<Either<Failure, String>> generateOtp(String purpose) async {
    await Future.delayed(Duration(milliseconds: 500));
    return Right('123456');
  }

  User _createMockUser() => User(
        id: uuid.v4(),
        phoneNumber: '+91 9876543210',
        email: 'user@securewealthbank.com',
        fullName: 'Rajesh Kumar',
        username: 'rajesh.kumar',
        avatar: 'https://via.placeholder.com/150',
        kycStatus: KycStatus(
          status: 'completed',
          lastUpdated: DateTime.now(),
          verificationDocument: 'aadhar_verified',
        ),
        createdAt: DateTime(2023, 1, 15),
        isKycVerified: true,
        isBiometricEnabled: true,
        isSimBinding: true,
        userMode: UserMode.retail,
      );
}

// ==================== Mock Accounts Repository ====================

class MockAccountsRepository implements AccountsRepository {
  @override
  Future<Either<Failure, List<BankAccount>>> getAllAccounts() async {
    await Future.delayed(Duration(milliseconds: 800));
    return Right([
      BankAccount(
        id: uuid.v4(),
        accountNumber: '****2345',
        accountType: 'savings',
        bankName: 'SecureWealth Bank',
        bankIconUrl: 'https://via.placeholder.com/48',
        branch: 'Bangalore',
        availableBalance: 524500.00,
        ledgerBalance: 524500.00,
        lastUpdated: DateTime.now(),
        isLinked: true,
        currency: 'INR',
        linkedMobileNumber: '+91 9876543210',
        accountHolderName: 'Rajesh Kumar',
      ),
      BankAccount(
        id: uuid.v4(),
        accountNumber: '****6789',
        accountType: 'current',
        bankName: 'HDFC Bank',
        bankIconUrl: 'https://via.placeholder.com/48',
        branch: 'Mumbai',
        availableBalance: 125000.00,
        ledgerBalance: 125000.00,
        lastUpdated: DateTime.now(),
        isLinked: true,
        currency: 'INR',
        linkedMobileNumber: '+91 9876543210',
        accountHolderName: 'Rajesh Kumar',
      ),
      BankAccount(
        id: uuid.v4(),
        accountNumber: '****1111',
        accountType: 'fd',
        bankName: 'ICICI Bank',
        bankIconUrl: 'https://via.placeholder.com/48',
        branch: 'Delhi',
        availableBalance: 250000.00,
        ledgerBalance: 250000.00,
        lastUpdated: DateTime.now(),
        isLinked: true,
        currency: 'INR',
        linkedMobileNumber: '+91 9876543210',
        accountHolderName: 'Rajesh Kumar',
      ),
    ]);
  }

  @override
  Future<Either<Failure, BankAccount>> getAccountDetails(
    String accountId,
  ) async {
    await Future.delayed(Duration(milliseconds: 500));
    return Right(
      BankAccount(
        id: accountId,
        accountNumber: '****2345',
        accountType: 'savings',
        bankName: 'SecureWealth Bank',
        bankIconUrl: 'https://via.placeholder.com/48',
        branch: 'Bangalore',
        availableBalance: 524500.00,
        ledgerBalance: 524500.00,
        lastUpdated: DateTime.now(),
        isLinked: true,
        currency: 'INR',
        linkedMobileNumber: '+91 9876543210',
        accountHolderName: 'Rajesh Kumar',
      ),
    );
  }

  @override
  Future<Either<Failure, void>> linkAccount(String bankCode) async {
    await Future.delayed(Duration(seconds: 1));
    return Right(null);
  }

  @override
  Future<Either<Failure, List<LinkedInstitution>>>
      getLinkedInstitutions() async {
    await Future.delayed(Duration(milliseconds: 500));
    return Right([
      LinkedInstitution(
        id: uuid.v4(),
        bankName: 'SecureWealth Bank',
        bankCode: 'SWEALTH',
        bankIconUrl: 'https://via.placeholder.com/48',
        linkedAccountsCount: 1,
        linkedDate: DateTime(2023, 1, 15),
        isActive: true,
      ),
      LinkedInstitution(
        id: uuid.v4(),
        bankName: 'HDFC Bank',
        bankCode: 'HDFCBANK',
        bankIconUrl: 'https://via.placeholder.com/48',
        linkedAccountsCount: 1,
        linkedDate: DateTime(2023, 6, 20),
        isActive: true,
      ),
      LinkedInstitution(
        id: uuid.v4(),
        bankName: 'ICICI Bank',
        bankCode: 'ICICIBANK',
        bankIconUrl: 'https://via.placeholder.com/48',
        linkedAccountsCount: 1,
        linkedDate: DateTime(2023, 8, 10),
        isActive: true,
      ),
    ]);
  }

  @override
  Future<Either<Failure, NetWorthSummary>> getNetWorth() async {
    await Future.delayed(Duration(milliseconds: 800));
    return Right(
      NetWorthSummary(
        totalAssets: 2500000.00,
        totalLiabilities: 1500000.00,
        netWorth: 1000000.00,
        assetBreakdown: {
          'bank_accounts': 900000.00,
          'investments': 800000.00,
          'deposits': 400000.00,
          'property': 400000.00,
        },
        liabilityBreakdown: {'home_loan': 1000000.00, 'credit_card': 500000.00},
        calculatedAt: DateTime.now(),
        trend: [
          NetWorthTrend(
            date: DateTime.now().subtract(Duration(days: 30)),
            value: 950000,
          ),
          NetWorthTrend(
            date: DateTime.now().subtract(Duration(days: 20)),
            value: 980000,
          ),
          NetWorthTrend(
            date: DateTime.now().subtract(Duration(days: 10)),
            value: 1000000,
          ),
          NetWorthTrend(date: DateTime.now(), value: 1000000),
        ],
      ),
    );
  }

  @override
  Future<Either<Failure, List<Transaction>>> getAccountStatements(
    String accountId, {
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    await Future.delayed(Duration(milliseconds: 800));
    return Right(_generateMockTransactions(10));
  }
}

// ==================== Mock Transactions Repository ====================

class MockTransactionsRepository implements TransactionsRepository {
  @override
  Future<Either<Failure, List<Transaction>>> getTransactionHistory({
    String? accountId,
    String? category,
    DateTime? fromDate,
    DateTime? toDate,
    int limit = 20,
  }) async {
    await Future.delayed(Duration(milliseconds: 800));
    return Right(_generateMockTransactions(limit));
  }

  @override
  Future<Either<Failure, Transaction>> getTransactionDetails(String id) async {
    await Future.delayed(Duration(milliseconds: 500));
    return Right(_generateMockTransactions(1).first);
  }

  @override
  Future<Either<Failure, TransactionReceipt>> performTransfer(
    String fromAccountId,
    String toAccountId,
    double amount,
    String description,
  ) async {
    await Future.delayed(Duration(seconds: 2));
    return Right(
      TransactionReceipt(
        id: uuid.v4(),
        transactionId: uuid.v4(),
        fromAccount: 'XXXX2345',
        toAccount: 'XXXX6789',
        amount: amount,
        status: 'completed',
        timestamp: DateTime.now(),
        utrNumber: 'UTR${DateTime.now().millisecondsSinceEpoch}',
        receiptUrl: 'https://via.placeholder.com/pdf',
      ),
    );
  }

  @override
  Future<Either<Failure, RiskAssessment>> checkRiskForTransfer(
    String fromAccountId,
    String toAccountId,
    double amount,
  ) async {
    await Future.delayed(Duration(milliseconds: 500));

    // Simulate risk scoring based on amount
    late String riskLevel;
    late double riskScore;
    late String action;
    late List<String> factors;

    if (amount > 100000) {
      riskScore = 0.75;
      riskLevel = 'HIGH';
      action = 'step_up';
      factors = ['High amount transfer', 'New beneficiary', 'Unusual time'];
    } else {
      riskScore = 0.2;
      riskLevel = 'LOW';
      action = 'allow';
      factors = [];
    }

    return Right(
      RiskAssessment(
        id: uuid.v4(),
        action: 'transfer',
        riskScore: riskScore,
        riskLevel: riskLevel,
        riskFactors: factors,
        humanReadableReason: 'Risk assessment based on transaction patterns',
        recommendedAction: action,
        assessedAt: DateTime.now(),
      ),
    );
  }

  @override
  Future<Either<Failure, List<Beneficiary>>> getBeneficiaries() async {
    await Future.delayed(Duration(milliseconds: 500));
    return Right([
      Beneficiary(
        id: uuid.v4(),
        name: 'Priya Sharma',
        accountNumber: '1234567890123456',
        ifscCode: 'HDFC0000789',
        bankName: 'HDFC Bank',
        accountType: 'savings',
        addedDate: DateTime(2023, 6, 1),
        coolingPeriodEndDate: null,
        isVerified: true,
        isOwnAccount: false,
      ),
      Beneficiary(
        id: uuid.v4(),
        name: 'Personal Savings Account',
        accountNumber: '9876543210987654',
        ifscCode: 'ICICI0001234',
        bankName: 'ICICI Bank',
        accountType: 'savings',
        addedDate: DateTime(2023, 8, 15),
        coolingPeriodEndDate: null,
        isVerified: true,
        isOwnAccount: true,
      ),
    ]);
  }

  @override
  Future<Either<Failure, Beneficiary>> addBeneficiary(
    String accountNumber,
    String ifscCode,
    String accountHolderName,
  ) async {
    await Future.delayed(Duration(seconds: 1));
    return Right(
      Beneficiary(
        id: uuid.v4(),
        name: accountHolderName,
        accountNumber: accountNumber,
        ifscCode: ifscCode,
        bankName: 'Bank Name',
        accountType: 'savings',
        addedDate: DateTime.now(),
        coolingPeriodEndDate: DateTime.now().add(Duration(hours: 24)),
        isVerified: false,
        isOwnAccount: false,
      ),
    );
  }

  @override
  Future<Either<Failure, void>> removeBeneficiary(String id) async {
    await Future.delayed(Duration(milliseconds: 500));
    return Right(null);
  }

  @override
  Future<Either<Failure, bool>> verifyBeneficiary(String id) async {
    await Future.delayed(Duration(seconds: 1));
    return Right(true);
  }
}

// ==================== Other Mock Repositories ====================

class MockCardsRepository implements CardsRepository {
  @override
  Future<Either<Failure, List<Card>>> getAllCards() async {
    await Future.delayed(Duration(milliseconds: 600));
    return Right([
      Card(
        id: uuid.v4(),
        cardNumber: '4532123456789012',
        cardType: 'debit',
        cardBrand: 'Visa',
        holderName: 'Rajesh Kumar',
        expiryMonth: '12',
        expiryYear: '26',
        status: 'active',
        internationalEnabled: true,
        atmEnabled: true,
        posEnabled: true,
        ecommerceEnabled: true,
        monthlyLimit: 500000,
        usedLimit: 125000,
        issuedDate: DateTime(2023, 1, 15),
        cvv: null,
      ),
    ]);
  }

  @override
  Future<Either<Failure, Card>> getCardDetails(String cardId) async {
    await Future.delayed(Duration(milliseconds: 400));
    return (await getAllCards()).fold(
      (l) => Left(l),
      (cards) => Right(cards.first),
    );
  }

  @override
  Future<Either<Failure, void>> blockCard(String cardId) async {
    await Future.delayed(Duration(milliseconds: 500));
    return Right(null);
  }

  @override
  Future<Either<Failure, void>> unblockCard(String cardId) async {
    await Future.delayed(Duration(milliseconds: 500));
    return Right(null);
  }

  @override
  Future<Either<Failure, void>> toggleInternationalUsage(
    String cardId,
    bool enabled,
  ) async {
    await Future.delayed(Duration(milliseconds: 400));
    return Right(null);
  }

  @override
  Future<Either<Failure, void>> toggleATMUsage(
    String cardId,
    bool enabled,
  ) async {
    await Future.delayed(Duration(milliseconds: 400));
    return Right(null);
  }

  @override
  Future<Either<Failure, void>> togglePOSUsage(
    String cardId,
    bool enabled,
  ) async {
    await Future.delayed(Duration(milliseconds: 400));
    return Right(null);
  }

  @override
  Future<Either<Failure, void>> toggleEcommerceUsage(
    String cardId,
    bool enabled,
  ) async {
    await Future.delayed(Duration(milliseconds: 400));
    return Right(null);
  }

  @override
  Future<Either<Failure, void>> setCardLimits(
    String cardId,
    double limit,
  ) async {
    await Future.delayed(Duration(milliseconds: 400));
    return Right(null);
  }

  @override
  Future<Either<Failure, List<Transaction>>> getCardTransactions(
    String cardId,
  ) async {
    await Future.delayed(Duration(milliseconds: 600));
    return Right(_generateMockTransactions(10));
  }

  @override
  Future<Either<Failure, Card>> applyForCard(
    Map<String, dynamic> details,
  ) async {
    await Future.delayed(Duration(seconds: 1));
    return (await getAllCards()).fold(
      (l) => Left(l),
      (cards) => Right(cards.first),
    );
  }
}

class MockDepositsRepository implements DepositsRepository {
  @override
  Future<Either<Failure, List<Deposit>>> getAllDeposits() async {
    await Future.delayed(Duration(milliseconds: 600));
    return Right([
      Deposit(
        id: uuid.v4(),
        depositType: 'fd',
        principalAmount: 250000,
        currentAmount: 265000,
        interestRate: 6.5,
        tenureMonths: 12,
        startDate: DateTime.now().subtract(Duration(days: 60)),
        maturityDate: DateTime.now().add(Duration(days: 305)),
        status: 'active',
        autoDematOnMaturity: false,
        standingInstructionId: null,
        sourceAccountId: 'acc_001',
      ),
    ]);
  }

  @override
  Future<Either<Failure, Deposit>> getDepositDetails(String depositId) async {
    await Future.delayed(Duration(milliseconds: 400));
    return (await getAllDeposits()).fold(
      (l) => Left(l),
      (deposits) => Right(deposits.first),
    );
  }

  @override
  Future<Either<Failure, Deposit>> createFixedDeposit(
    String accountId,
    double amount,
    int tenureMonths,
    double rateOfInterest,
  ) async {
    await Future.delayed(Duration(seconds: 1));
    return Right(
      Deposit(
        id: uuid.v4(),
        depositType: 'fd',
        principalAmount: amount,
        currentAmount: amount,
        interestRate: rateOfInterest,
        tenureMonths: tenureMonths,
        startDate: DateTime.now(),
        maturityDate: DateTime.now().add(Duration(days: tenureMonths * 30)),
        status: 'active',
        autoDematOnMaturity: false,
        sourceAccountId: accountId,
        standingInstructionId: null,
      ),
    );
  }

  @override
  Future<Either<Failure, Deposit>> createRecurringDeposit(
    String accountId,
    double monthlyAmount,
    int tenureMonths,
    double rateOfInterest,
  ) async {
    await Future.delayed(Duration(seconds: 1));
    return Right(
      Deposit(
        id: uuid.v4(),
        depositType: 'rd',
        principalAmount: monthlyAmount * tenureMonths,
        currentAmount: monthlyAmount * tenureMonths,
        interestRate: rateOfInterest,
        tenureMonths: tenureMonths,
        startDate: DateTime.now(),
        maturityDate: DateTime.now().add(Duration(days: tenureMonths * 30)),
        status: 'active',
        autoDematOnMaturity: false,
        sourceAccountId: accountId,
        standingInstructionId: null,
      ),
    );
  }

  @override
  Future<Either<Failure, void>> closeDeposit(String depositId) async {
    await Future.delayed(Duration(milliseconds: 500));
    return Right(null);
  }

  @override
  Future<Either<Failure, double>> calculateMaturityAmount(
    double principal,
    double rate,
    int months,
  ) async {
    await Future.delayed(Duration(milliseconds: 200));
    double maturity = principal * (1 + (rate / 100) * (months / 12));
    return Right(maturity);
  }
}

class MockPortfolioRepository implements PortfolioRepository {
  @override
  Future<Either<Failure, Portfolio>> getPortfolio() async {
    await Future.delayed(Duration(milliseconds: 800));
    return Right(
      Portfolio(
        id: uuid.v4(),
        userId: 'user_001',
        totalInvested: 500000,
        currentValue: 545000,
        gainLoss: 45000,
        gainLossPercentage: 9.0,
        holdings: [],
        sipPlans: [],
        riskProfile: 'moderate',
        lastRebalanceDate: DateTime.now().subtract(Duration(days: 30)),
      ),
    );
  }

  @override
  Future<Either<Failure, List<Holding>>> getHoldings() async {
    await Future.delayed(Duration(milliseconds: 600));
    return Right([
      Holding(
        id: uuid.v4(),
        type: 'mutual_fund',
        symbol: 'AXIS',
        name: 'Axis Bluechip Fund',
        quantity: 100,
        currentPrice: 1500,
        investmentValue: 150000,
        currentValue: 165000,
        gainLoss: 15000,
        gainLossPercentage: 10.0,
        sector: 'Diversified',
        purchaseDate: DateTime(2023, 1, 1),
      ),
    ]);
  }

  @override
  Future<Either<Failure, List<SipPlan>>> getSipPlans() async {
    await Future.delayed(Duration(milliseconds: 600));
    return Right([
      SipPlan(
        id: uuid.v4(),
        fundName: 'ICICI Prudential Bluechip Fund',
        monthlyAmount: 5000,
        startDate: DateTime(2023, 6, 1),
        endDate: null,
        monthsCompleted: 8,
        totalMonths: 60,
        status: 'active',
        totalInvested: 40000,
        currentValue: 43000,
      ),
    ]);
  }

  @override
  Future<Either<Failure, Holding>> getHoldingDetails(String holdingId) async {
    await Future.delayed(Duration(milliseconds: 400));
    return (await getHoldings()).fold(
      (l) => Left(l),
      (holdings) => Right(holdings.first),
    );
  }

  @override
  Future<Either<Failure, void>> createSip(
    String fundName,
    double monthlyAmount,
    DateTime startDate,
  ) async {
    await Future.delayed(Duration(seconds: 1));
    return Right(null);
  }

  @override
  Future<Either<Failure, void>> modifySip(
    String sipId,
    double newAmount,
  ) async {
    await Future.delayed(Duration(milliseconds: 500));
    return Right(null);
  }

  @override
  Future<Either<Failure, void>> pauseSip(String sipId) async {
    await Future.delayed(Duration(milliseconds: 500));
    return Right(null);
  }

  @override
  Future<Either<Failure, void>> resumeSip(String sipId) async {
    await Future.delayed(Duration(milliseconds: 500));
    return Right(null);
  }

  @override
  Future<Either<Failure, void>> cancelSip(String sipId) async {
    await Future.delayed(Duration(milliseconds: 500));
    return Right(null);
  }

  @override
  Future<Either<Failure, RiskAssessment>> checkRebalanceRisk() async {
    await Future.delayed(Duration(milliseconds: 500));
    return Right(
      RiskAssessment(
        id: uuid.v4(),
        action: 'rebalance',
        riskScore: 0.3,
        riskLevel: 'LOW',
        riskFactors: [],
        humanReadableReason: 'Safe to rebalance',
        recommendedAction: 'allow',
        assessedAt: DateTime.now(),
      ),
    );
  }
}

// Placeholder classes for remaining repositories
class MockGoalsRepository implements GoalsRepository {
  @override
  Future<Either<Failure, List<Goal>>> getAllGoals() => _future([]);
  @override
  Future<Either<Failure, Goal>> getGoalDetails(String goalId) => _future(
        Goal(
          id: '',
          title: '',
          category: '',
          targetAmount: 0,
          savedAmount: 0,
          targetDate: DateTime.now(),
          createdDate: DateTime.now(),
          status: '',
          suggestedMonthlySavings: null,
          successProbability: null,
        ),
      );
  @override
  Future<Either<Failure, Goal>> createGoal(
    String title,
    String category,
    double targetAmount,
    DateTime targetDate,
  ) =>
      _future(
        Goal(
          id: '',
          title: '',
          category: '',
          targetAmount: 0,
          savedAmount: 0,
          targetDate: DateTime.now(),
          createdDate: DateTime.now(),
          status: '',
          suggestedMonthlySavings: null,
          successProbability: null,
        ),
      );
  @override
  Future<Either<Failure, void>> updateGoal(String goalId, Goal updatedGoal) =>
      _future(null);
  @override
  Future<Either<Failure, void>> deleteGoal(String goalId) => _future(null);
  @override
  Future<Either<Failure, Map<String, dynamic>>> getWhatIfSimulation(
    String goalId,
    double monthlyInvestment,
  ) =>
      _future({});
}

class MockInsightsRepository implements InsightsRepository {
  @override
  Future<Either<Failure, List<Insight>>> getInsights() => _future([]);
  @override
  Future<Either<Failure, List<Recommendation>>> getRecommendations() =>
      _future([]);
  @override
  Future<Either<Failure, SpendingAnalysis>> getSpendingAnalysis() => _future(
        SpendingAnalysis(
          currentMonthTotal: 0,
          previousMonthTotal: 0,
          changePercent: 0,
          categoryBreakdown: {},
          topCategories: [],
          recurringTransactions: [],
          anomalies: [],
        ),
      );
  @override
  Future<Either<Failure, String>> explainRecommendation(
    String recommendationId,
  ) =>
      _future('');
  @override
  Future<Either<Failure, Insight>> getInsightDetails(String insightId) =>
      _future(
        Insight(
          id: '',
          title: '',
          description: '',
          category: '',
          confidence: 0,
          actionable: '',
          explanation: null,
          metadata: {},
          generatedAt: DateTime.now(),
        ),
      );
}

class MockMarketsRepository implements MarketsRepository {
  @override
  Future<Either<Failure, MarketSnapshot>> getMarketSnapshot() => _future(
        MarketSnapshot(
          sensexValue: '68000',
          sensexChange: 250,
          sensexChangePercent: 0.37,
          niftyValue: '20500',
          niftyChange: 75,
          niftyChangePercent: 0.37,
          bankNiftyValue: '45000',
          bankNiftyChange: 200,
          bankNiftyChangePercent: 0.45,
          timestamp: DateTime.now(),
          sectorIndices: [],
        ),
      );
  @override
  Future<Either<Failure, List<MarketTrend>>> getTrends() => _future([]);
  @override
  Future<Either<Failure, MarketTrend>> getTrendDetails(String trendId) =>
      _future(
        MarketTrend(
          title: '',
          description: '',
          category: '',
          sentiment: '',
          recommendation: '',
          impactScore: 0,
          date: DateTime.now(),
          source: null,
        ),
      );
  @override
  Future<Either<Failure, List<MarketTrend>>> getTrendsByCategory(
    String category,
  ) =>
      _future([]);
}

class MockStockRepository implements StockRepository {
  @override
  Future<Either<Failure, StockAnalysis>> getStockAnalysis(String symbol) =>
      _future(
        StockAnalysis(
          symbol: '',
          companyName: '',
          currentPrice: 0,
          priceChange: 0,
          priceChangePercent: 0,
          pe: 0,
          pb: 0,
          marketCap: 0,
          sector: '',
          industry: '',
          sentiment: '',
          priceHistory: [],
          topNews: [],
          recommendation: '',
          explainableReason: '',
          isFitForProfile: false,
        ),
      );
  @override
  Future<Either<Failure, List<StockAnalysis>>> searchStocks(String query) =>
      _future([]);
  @override
  Future<Either<Failure, List<StockAnalysis>>> getWatchlist() => _future([]);
  @override
  Future<Either<Failure, void>> addToWatchlist(String symbol) => _future(null);
  @override
  Future<Either<Failure, void>> removeFromWatchlist(String symbol) =>
      _future(null);
}

class MockAssetsRepository implements AssetsRepository {
  @override
  Future<Either<Failure, List<Asset>>> getAllAssets() => _future([]);
  @override
  Future<Either<Failure, Asset>> getAssetDetails(String assetId) => _future(
        Asset(
          id: '',
          type: '',
          name: '',
          description: '',
          currentValue: 0,
          valuationDate: DateTime.now(),
          valuationHistory: [],
          documentUrl: null,
        ),
      );
  @override
  Future<Either<Failure, Asset>> createAsset(
    String type,
    String name,
    double value,
  ) =>
      _future(
        Asset(
          id: '',
          type: '',
          name: '',
          description: '',
          currentValue: 0,
          valuationDate: DateTime.now(),
          valuationHistory: [],
          documentUrl: null,
        ),
      );
  @override
  Future<Either<Failure, void>> updateAssetValue(
    String assetId,
    double newValue,
  ) =>
      _future(null);
  @override
  Future<Either<Failure, void>> deleteAsset(String assetId) => _future(null);
  @override
  Future<Either<Failure, List<Liability>>> getAllLiabilities() => _future([]);
  @override
  Future<Either<Failure, Liability>> getLiabilityDetails(String liabilityId) =>
      _future(
        Liability(
          id: '',
          type: '',
          lenderName: '',
          principalAmount: 0,
          outstandingAmount: 0,
          monthlyEmi: 0,
          interestRate: 0,
          startDate: DateTime.now(),
          maturityDate: DateTime.now(),
          remainingMonths: 0,
          status: '',
        ),
      );
  @override
  Future<Either<Failure, Liability>> createLiability(
    String type,
    String lenderName,
    double amount,
  ) =>
      _future(
        Liability(
          id: '',
          type: '',
          lenderName: '',
          principalAmount: 0,
          outstandingAmount: 0,
          monthlyEmi: 0,
          interestRate: 0,
          startDate: DateTime.now(),
          maturityDate: DateTime.now(),
          remainingMonths: 0,
          status: '',
        ),
      );
  @override
  Future<Either<Failure, void>> updateLiability(
    String liabilityId,
    Liability updated,
  ) =>
      _future(null);
  @override
  Future<Either<Failure, void>> deleteLiability(String liabilityId) =>
      _future(null);
}

class MockTaxRepository implements TaxRepository {
  @override
  Future<Either<Failure, TaxSummary>> getTaxSummary() => _future(
        TaxSummary(
          totalIncome: 0,
          taxableIncome: 0,
          estimatedTax: 0,
          opportunities: [],
          documents: [],
          calculatedAt: DateTime.now(),
        ),
      );
  @override
  Future<Either<Failure, List<TaxSavingOpportunity>>>
      getTaxSavingOpportunities() => _future([]);
  @override
  Future<Either<Failure, String>> downloadTaxReport() => _future('');
}

class MockSecurityRepository implements SecurityRepository {
  @override
  Future<Either<Failure, double>> getSecurityScore() => _future(82.5);
  @override
  Future<Either<Failure, List<SecurityEvent>>> getSecurityEvents() =>
      _future([]);
  @override
  Future<Either<Failure, List<TrustedDevice>>> getTrustedDevices() =>
      _future([]);
  @override
  Future<Either<Failure, TrustedDevice>> registerTrustedDevice(
    String deviceId,
  ) =>
      _future(
        TrustedDevice(
          id: '',
          deviceId: '',
          deviceName: '',
          deviceType: '',
          registeredDate: DateTime.now(),
          lastUsedDate: DateTime.now(),
          isTrusted: false,
          isCurrentDevice: false,
        ),
      );
  @override
  Future<Either<Failure, void>> removeTrustedDevice(String deviceId) =>
      _future(null);
  @override
  Future<Either<Failure, RiskAssessment>> assessRisk(
    String action,
    Map<String, dynamic> parameters,
  ) =>
      _future(
        RiskAssessment(
          id: '',
          action: '',
          riskScore: 0,
          riskLevel: 'LOW',
          riskFactors: [],
          humanReadableReason: '',
          recommendedAction: '',
          assessedAt: DateTime.now(),
        ),
      );
  @override
  Future<Either<Failure, void>> reportFraud(String description) =>
      _future(null);
  @override
  Future<Either<Failure, List<FraudAlert>>> getFraudAlerts() => _future([]);
}

class MockNotificationsRepository implements NotificationsRepository {
  @override
  Future<Either<Failure, List<Notification>>> getNotifications() => _future([]);
  @override
  Future<Either<Failure, void>> markAsRead(String notificationId) =>
      _future(null);
  @override
  Future<Either<Failure, void>> updatePreferences(
    Map<String, bool> preferences,
  ) =>
      _future(null);
}

class MockProfileRepository implements ProfileRepository {
  @override
  Future<Either<Failure, UserProfile>> getUserProfile() => _future(
        UserProfile(
          userId: '',
          phoneNumber: '',
          email: '',
          fullName: '',
          panNumber: null,
          aadharNumber: null,
          address: null,
          city: null,
          state: null,
          pinCode: null,
          dateOfBirth: null,
          gender: null,
          occupation: null,
          annualIncome: null,
          riskProfile: null,
          consentProvided: false,
          aiUsageConsent: false,
          lastUpdated: DateTime.now(),
        ),
      );
  @override
  Future<Either<Failure, void>> updateUserProfile(UserProfile profile) =>
      _future(null);
  @override
  Future<Either<Failure, void>> changePassword(
    String oldPassword,
    String newPassword,
  ) =>
      _future(null);
  @override
  Future<Either<Failure, void>> changeMpin(String oldMpin, String newMpin) =>
      _future(null);
  @override
  Future<Either<Failure, void>> updateLanguage(String language) =>
      _future(null);
  @override
  Future<Either<Failure, void>> updateTheme(String theme) => _future(null);
}

class MockSupportRepository implements SupportRepository {
  @override
  Future<Either<Failure, List<SupportTicket>>> getTickets() => _future([]);
  @override
  Future<Either<Failure, SupportTicket>> getTicketDetails(String ticketId) =>
      _future(
        SupportTicket(
          id: '',
          title: '',
          description: '',
          category: '',
          priority: '',
          status: '',
          createdAt: DateTime.now(),
          updatedAt: null,
          resolution: null,
          attachments: [],
        ),
      );
  @override
  Future<Either<Failure, SupportTicket>> createTicket(
    String title,
    String description,
    String category,
  ) =>
      _future(
        SupportTicket(
          id: '',
          title: '',
          description: '',
          category: '',
          priority: '',
          status: '',
          createdAt: DateTime.now(),
          updatedAt: null,
          resolution: null,
          attachments: [],
        ),
      );
  @override
  Future<Either<Failure, void>> updateTicket(String ticketId, String update) =>
      _future(null);
  @override
  Future<Either<Failure, void>> closeTicket(String ticketId) => _future(null);
}

class MockAssistantRepository implements AssistantRepository {
  @override
  Future<Either<Failure, ChatMessage>> sendMessage(
    String message,
    String sessionId,
  ) =>
      _future(
        ChatMessage(
          id: '',
          sessionId: '',
          text: '',
          role: '',
          timestamp: DateTime.now(),
          sourceReferences: null,
          isSensitiveDataMasked: false,
        ),
      );
  @override
  Future<Either<Failure, List<ChatMessage>>> getConversation(
    String sessionId,
  ) =>
      _future([]);
  @override
  Future<Either<Failure, String>> createNewSession() => _future('');
}

class MockCorporateRepository implements CorporateRepository {
  @override
  Future<Either<Failure, CorporateProfile>> getProfile() => _future(
        CorporateProfile(
          id: '',
          companyName: '',
          cin: '',
          gstNumber: '',
          industry: '',
          annualRevenue: 0,
          employeeCount: 0,
          registrationDate: DateTime.now(),
        ),
      );
  @override
  Future<Either<Failure, CorporateCashFlowSummary>> getCashFlowSummary() =>
      _future(
        CorporateCashFlowSummary(
          monthlyInflow: 0,
          monthlyOutflow: 0,
          netCashFlow: 0,
          projectedCashflow: 0,
          calculatedAt: DateTime.now(),
        ),
      );
  @override
  Future<Either<Failure, List<TeamMember>>> getTeamMembers() => _future([]);
  @override
  Future<Either<Failure, void>> addTeamMember(
    String email,
    String role,
    List<String> permissions,
  ) =>
      _future(null);
  @override
  Future<Either<Failure, void>> updateTeamMemberRole(
    String memberId,
    String role,
  ) =>
      _future(null);
  @override
  Future<Either<Failure, void>> removeTeamMember(String memberId) =>
      _future(null);
}

// ==================== Helper Functions ====================

Future<Either<Failure, T>> _future<T>(T value) {
  return Future.delayed(Duration(milliseconds: 400), () => Right(value));
}

List<Transaction> _generateMockTransactions(int count) {
  final transactions = <Transaction>[];
  final categories = [
    'salary',
    'shopping',
    'food',
    'transfer',
    'atm',
    'bill',
    'investment',
  ];

  for (int i = 0; i < count; i++) {
    final isDebit = i % 2 == 0;
    transactions.add(
      Transaction(
        id: uuid.v4(),
        accountId: uuid.v4(),
        type: isDebit ? 'debit' : 'credit',
        category: categories[i % categories.length],
        amount: isDebit
            ? (1000 + i * 500).toDouble()
            : (5000 + i * 2000).toDouble(),
        currency: 'INR',
        description: isDebit ? 'Payment to merchant' : 'Salary credited',
        status: 'completed',
        transactionDate: DateTime.now().subtract(Duration(days: i)),
        beneficiary: isDebit ? 'Merchant ABC' : 'Employer Inc',
        referenceNumber: 'REF${DateTime.now().millisecondsSinceEpoch}$i',
        isFlagged: i == 2, // Flag one transaction
        flagReason: i == 2 ? 'Unusual amount' : null,
        riskScore: i == 2 ? 0.65 : null,
      ),
    );
  }

  return transactions;
}
