// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'domain_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_User _$UserFromJson(Map<String, dynamic> json) => _User(
      id: json['id'] as String,
      phoneNumber: json['phoneNumber'] as String,
      email: json['email'] as String,
      fullName: json['fullName'] as String,
      username: json['username'] as String,
      avatar: json['avatar'] as String,
      kycStatus: KycStatus.fromJson(json['kycStatus'] as Map<String, dynamic>),
      createdAt: DateTime.parse(json['createdAt'] as String),
      isKycVerified: json['isKycVerified'] as bool,
      isBiometricEnabled: json['isBiometricEnabled'] as bool,
      isSimBinding: json['isSimBinding'] as bool,
      userMode: $enumDecode(_$UserModeEnumMap, json['userMode']),
    );

Map<String, dynamic> _$UserToJson(_User instance) => <String, dynamic>{
      'id': instance.id,
      'phoneNumber': instance.phoneNumber,
      'email': instance.email,
      'fullName': instance.fullName,
      'username': instance.username,
      'avatar': instance.avatar,
      'kycStatus': instance.kycStatus,
      'createdAt': instance.createdAt.toIso8601String(),
      'isKycVerified': instance.isKycVerified,
      'isBiometricEnabled': instance.isBiometricEnabled,
      'isSimBinding': instance.isSimBinding,
      'userMode': _$UserModeEnumMap[instance.userMode]!,
    };

const _$UserModeEnumMap = {
  UserMode.retail: 'retail',
  UserMode.corporate: 'corporate',
  UserMode.nri: 'nri',
  UserMode.soleProprietor: 'soleProprietor',
};

_KycStatus _$KycStatusFromJson(Map<String, dynamic> json) => _KycStatus(
      status: json['status'] as String,
      lastUpdated: DateTime.parse(json['lastUpdated'] as String),
      verificationDocument: json['verificationDocument'] as String?,
    );

Map<String, dynamic> _$KycStatusToJson(_KycStatus instance) =>
    <String, dynamic>{
      'status': instance.status,
      'lastUpdated': instance.lastUpdated.toIso8601String(),
      'verificationDocument': instance.verificationDocument,
    };

_UserProfile _$UserProfileFromJson(Map<String, dynamic> json) => _UserProfile(
      userId: json['userId'] as String,
      phoneNumber: json['phoneNumber'] as String,
      email: json['email'] as String,
      fullName: json['fullName'] as String,
      panNumber: json['panNumber'] as String?,
      aadharNumber: json['aadharNumber'] as String?,
      address: json['address'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      pinCode: json['pinCode'] as String?,
      dateOfBirth: json['dateOfBirth'] as String?,
      gender: json['gender'] as String?,
      occupation: json['occupation'] as String?,
      annualIncome: json['annualIncome'] as String?,
      riskProfile: json['riskProfile'] as String?,
      consentProvided: json['consentProvided'] as bool,
      aiUsageConsent: json['aiUsageConsent'] as bool,
      lastUpdated: DateTime.parse(json['lastUpdated'] as String),
    );

Map<String, dynamic> _$UserProfileToJson(_UserProfile instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'phoneNumber': instance.phoneNumber,
      'email': instance.email,
      'fullName': instance.fullName,
      'panNumber': instance.panNumber,
      'aadharNumber': instance.aadharNumber,
      'address': instance.address,
      'city': instance.city,
      'state': instance.state,
      'pinCode': instance.pinCode,
      'dateOfBirth': instance.dateOfBirth,
      'gender': instance.gender,
      'occupation': instance.occupation,
      'annualIncome': instance.annualIncome,
      'riskProfile': instance.riskProfile,
      'consentProvided': instance.consentProvided,
      'aiUsageConsent': instance.aiUsageConsent,
      'lastUpdated': instance.lastUpdated.toIso8601String(),
    };

_BankAccount _$BankAccountFromJson(Map<String, dynamic> json) => _BankAccount(
      id: json['id'] as String,
      accountNumber: json['accountNumber'] as String,
      accountType: json['accountType'] as String,
      bankName: json['bankName'] as String,
      bankIconUrl: json['bankIconUrl'] as String,
      branch: json['branch'] as String,
      availableBalance: (json['availableBalance'] as num).toDouble(),
      ledgerBalance: (json['ledgerBalance'] as num).toDouble(),
      lastUpdated: DateTime.parse(json['lastUpdated'] as String),
      isLinked: json['isLinked'] as bool,
      currency: json['currency'] as String,
      linkedMobileNumber: json['linkedMobileNumber'] as String?,
      accountHolderName: json['accountHolderName'] as String?,
    );

Map<String, dynamic> _$BankAccountToJson(_BankAccount instance) =>
    <String, dynamic>{
      'id': instance.id,
      'accountNumber': instance.accountNumber,
      'accountType': instance.accountType,
      'bankName': instance.bankName,
      'bankIconUrl': instance.bankIconUrl,
      'branch': instance.branch,
      'availableBalance': instance.availableBalance,
      'ledgerBalance': instance.ledgerBalance,
      'lastUpdated': instance.lastUpdated.toIso8601String(),
      'isLinked': instance.isLinked,
      'currency': instance.currency,
      'linkedMobileNumber': instance.linkedMobileNumber,
      'accountHolderName': instance.accountHolderName,
    };

_LinkedInstitution _$LinkedInstitutionFromJson(Map<String, dynamic> json) =>
    _LinkedInstitution(
      id: json['id'] as String,
      bankName: json['bankName'] as String,
      bankCode: json['bankCode'] as String,
      bankIconUrl: json['bankIconUrl'] as String,
      linkedAccountsCount: (json['linkedAccountsCount'] as num).toInt(),
      linkedDate: DateTime.parse(json['linkedDate'] as String),
      isActive: json['isActive'] as bool,
    );

Map<String, dynamic> _$LinkedInstitutionToJson(_LinkedInstitution instance) =>
    <String, dynamic>{
      'id': instance.id,
      'bankName': instance.bankName,
      'bankCode': instance.bankCode,
      'bankIconUrl': instance.bankIconUrl,
      'linkedAccountsCount': instance.linkedAccountsCount,
      'linkedDate': instance.linkedDate.toIso8601String(),
      'isActive': instance.isActive,
    };

_NetWorthSummary _$NetWorthSummaryFromJson(Map<String, dynamic> json) =>
    _NetWorthSummary(
      totalAssets: (json['totalAssets'] as num).toDouble(),
      totalLiabilities: (json['totalLiabilities'] as num).toDouble(),
      netWorth: (json['netWorth'] as num).toDouble(),
      assetBreakdown: (json['assetBreakdown'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
      liabilityBreakdown:
          (json['liabilityBreakdown'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
      calculatedAt: DateTime.parse(json['calculatedAt'] as String),
      trend: (json['trend'] as List<dynamic>)
          .map((e) => NetWorthTrend.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NetWorthSummaryToJson(_NetWorthSummary instance) =>
    <String, dynamic>{
      'totalAssets': instance.totalAssets,
      'totalLiabilities': instance.totalLiabilities,
      'netWorth': instance.netWorth,
      'assetBreakdown': instance.assetBreakdown,
      'liabilityBreakdown': instance.liabilityBreakdown,
      'calculatedAt': instance.calculatedAt.toIso8601String(),
      'trend': instance.trend,
    };

_NetWorthTrend _$NetWorthTrendFromJson(Map<String, dynamic> json) =>
    _NetWorthTrend(
      date: DateTime.parse(json['date'] as String),
      value: (json['value'] as num).toDouble(),
    );

Map<String, dynamic> _$NetWorthTrendToJson(_NetWorthTrend instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'value': instance.value,
    };

_Transaction _$TransactionFromJson(Map<String, dynamic> json) => _Transaction(
      id: json['id'] as String,
      accountId: json['accountId'] as String,
      type: json['type'] as String,
      category: json['category'] as String,
      amount: (json['amount'] as num).toDouble(),
      currency: json['currency'] as String,
      description: json['description'] as String,
      status: json['status'] as String,
      transactionDate: DateTime.parse(json['transactionDate'] as String),
      beneficiary: json['beneficiary'] as String?,
      referenceNumber: json['referenceNumber'] as String?,
      isFlagged: json['isFlagged'] as bool,
      flagReason: json['flagReason'] as String?,
      riskScore: (json['riskScore'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$TransactionToJson(_Transaction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'accountId': instance.accountId,
      'type': instance.type,
      'category': instance.category,
      'amount': instance.amount,
      'currency': instance.currency,
      'description': instance.description,
      'status': instance.status,
      'transactionDate': instance.transactionDate.toIso8601String(),
      'beneficiary': instance.beneficiary,
      'referenceNumber': instance.referenceNumber,
      'isFlagged': instance.isFlagged,
      'flagReason': instance.flagReason,
      'riskScore': instance.riskScore,
    };

_TransactionReceipt _$TransactionReceiptFromJson(Map<String, dynamic> json) =>
    _TransactionReceipt(
      id: json['id'] as String,
      transactionId: json['transactionId'] as String,
      fromAccount: json['fromAccount'] as String,
      toAccount: json['toAccount'] as String,
      amount: (json['amount'] as num).toDouble(),
      status: json['status'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      utrNumber: json['utrNumber'] as String?,
      receiptUrl: json['receiptUrl'] as String?,
    );

Map<String, dynamic> _$TransactionReceiptToJson(_TransactionReceipt instance) =>
    <String, dynamic>{
      'id': instance.id,
      'transactionId': instance.transactionId,
      'fromAccount': instance.fromAccount,
      'toAccount': instance.toAccount,
      'amount': instance.amount,
      'status': instance.status,
      'timestamp': instance.timestamp.toIso8601String(),
      'utrNumber': instance.utrNumber,
      'receiptUrl': instance.receiptUrl,
    };

_Beneficiary _$BeneficiaryFromJson(Map<String, dynamic> json) => _Beneficiary(
      id: json['id'] as String,
      name: json['name'] as String,
      accountNumber: json['accountNumber'] as String,
      ifscCode: json['ifscCode'] as String,
      bankName: json['bankName'] as String,
      accountType: json['accountType'] as String,
      addedDate: DateTime.parse(json['addedDate'] as String),
      coolingPeriodEndDate: json['coolingPeriodEndDate'] == null
          ? null
          : DateTime.parse(json['coolingPeriodEndDate'] as String),
      isVerified: json['isVerified'] as bool,
      isOwnAccount: json['isOwnAccount'] as bool,
    );

Map<String, dynamic> _$BeneficiaryToJson(_Beneficiary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'accountNumber': instance.accountNumber,
      'ifscCode': instance.ifscCode,
      'bankName': instance.bankName,
      'accountType': instance.accountType,
      'addedDate': instance.addedDate.toIso8601String(),
      'coolingPeriodEndDate': instance.coolingPeriodEndDate?.toIso8601String(),
      'isVerified': instance.isVerified,
      'isOwnAccount': instance.isOwnAccount,
    };

_Card _$CardFromJson(Map<String, dynamic> json) => _Card(
      id: json['id'] as String,
      cardNumber: json['cardNumber'] as String,
      cardType: json['cardType'] as String,
      cardBrand: json['cardBrand'] as String,
      holderName: json['holderName'] as String,
      expiryMonth: json['expiryMonth'] as String,
      expiryYear: json['expiryYear'] as String,
      status: json['status'] as String,
      internationalEnabled: json['internationalEnabled'] as bool,
      atmEnabled: json['atmEnabled'] as bool,
      posEnabled: json['posEnabled'] as bool,
      ecommerceEnabled: json['ecommerceEnabled'] as bool,
      monthlyLimit: (json['monthlyLimit'] as num).toDouble(),
      usedLimit: (json['usedLimit'] as num).toDouble(),
      issuedDate: DateTime.parse(json['issuedDate'] as String),
      cvv: json['cvv'] as String?,
    );

Map<String, dynamic> _$CardToJson(_Card instance) => <String, dynamic>{
      'id': instance.id,
      'cardNumber': instance.cardNumber,
      'cardType': instance.cardType,
      'cardBrand': instance.cardBrand,
      'holderName': instance.holderName,
      'expiryMonth': instance.expiryMonth,
      'expiryYear': instance.expiryYear,
      'status': instance.status,
      'internationalEnabled': instance.internationalEnabled,
      'atmEnabled': instance.atmEnabled,
      'posEnabled': instance.posEnabled,
      'ecommerceEnabled': instance.ecommerceEnabled,
      'monthlyLimit': instance.monthlyLimit,
      'usedLimit': instance.usedLimit,
      'issuedDate': instance.issuedDate.toIso8601String(),
      'cvv': instance.cvv,
    };

_Deposit _$DepositFromJson(Map<String, dynamic> json) => _Deposit(
      id: json['id'] as String,
      depositType: json['depositType'] as String,
      principalAmount: (json['principalAmount'] as num).toDouble(),
      currentAmount: (json['currentAmount'] as num).toDouble(),
      interestRate: (json['interestRate'] as num).toDouble(),
      tenureMonths: (json['tenureMonths'] as num).toInt(),
      startDate: DateTime.parse(json['startDate'] as String),
      maturityDate: DateTime.parse(json['maturityDate'] as String),
      status: json['status'] as String,
      autoDematOnMaturity: json['autoDematOnMaturity'] as bool,
      sourceAccountId: json['sourceAccountId'] as String,
      standingInstructionId: json['standingInstructionId'] as String?,
    );

Map<String, dynamic> _$DepositToJson(_Deposit instance) => <String, dynamic>{
      'id': instance.id,
      'depositType': instance.depositType,
      'principalAmount': instance.principalAmount,
      'currentAmount': instance.currentAmount,
      'interestRate': instance.interestRate,
      'tenureMonths': instance.tenureMonths,
      'startDate': instance.startDate.toIso8601String(),
      'maturityDate': instance.maturityDate.toIso8601String(),
      'status': instance.status,
      'autoDematOnMaturity': instance.autoDematOnMaturity,
      'sourceAccountId': instance.sourceAccountId,
      'standingInstructionId': instance.standingInstructionId,
    };

_Portfolio _$PortfolioFromJson(Map<String, dynamic> json) => _Portfolio(
      id: json['id'] as String,
      userId: json['userId'] as String,
      totalInvested: (json['totalInvested'] as num).toDouble(),
      currentValue: (json['currentValue'] as num).toDouble(),
      gainLoss: (json['gainLoss'] as num).toDouble(),
      gainLossPercentage: (json['gainLossPercentage'] as num).toDouble(),
      holdings: (json['holdings'] as List<dynamic>)
          .map((e) => Holding.fromJson(e as Map<String, dynamic>))
          .toList(),
      sipPlans: (json['sipPlans'] as List<dynamic>)
          .map((e) => SipPlan.fromJson(e as Map<String, dynamic>))
          .toList(),
      riskProfile: json['riskProfile'] as String,
      lastRebalanceDate: DateTime.parse(json['lastRebalanceDate'] as String),
    );

Map<String, dynamic> _$PortfolioToJson(_Portfolio instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'totalInvested': instance.totalInvested,
      'currentValue': instance.currentValue,
      'gainLoss': instance.gainLoss,
      'gainLossPercentage': instance.gainLossPercentage,
      'holdings': instance.holdings,
      'sipPlans': instance.sipPlans,
      'riskProfile': instance.riskProfile,
      'lastRebalanceDate': instance.lastRebalanceDate.toIso8601String(),
    };

_Holding _$HoldingFromJson(Map<String, dynamic> json) => _Holding(
      id: json['id'] as String,
      type: json['type'] as String,
      symbol: json['symbol'] as String,
      name: json['name'] as String,
      quantity: (json['quantity'] as num).toDouble(),
      currentPrice: (json['currentPrice'] as num).toDouble(),
      investmentValue: (json['investmentValue'] as num).toDouble(),
      currentValue: (json['currentValue'] as num).toDouble(),
      gainLoss: (json['gainLoss'] as num).toDouble(),
      gainLossPercentage: (json['gainLossPercentage'] as num).toDouble(),
      sector: json['sector'] as String,
      purchaseDate: DateTime.parse(json['purchaseDate'] as String),
    );

Map<String, dynamic> _$HoldingToJson(_Holding instance) => <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'symbol': instance.symbol,
      'name': instance.name,
      'quantity': instance.quantity,
      'currentPrice': instance.currentPrice,
      'investmentValue': instance.investmentValue,
      'currentValue': instance.currentValue,
      'gainLoss': instance.gainLoss,
      'gainLossPercentage': instance.gainLossPercentage,
      'sector': instance.sector,
      'purchaseDate': instance.purchaseDate.toIso8601String(),
    };

_SipPlan _$SipPlanFromJson(Map<String, dynamic> json) => _SipPlan(
      id: json['id'] as String,
      fundName: json['fundName'] as String,
      monthlyAmount: (json['monthlyAmount'] as num).toDouble(),
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
      monthsCompleted: (json['monthsCompleted'] as num).toInt(),
      totalMonths: (json['totalMonths'] as num).toInt(),
      status: json['status'] as String,
      totalInvested: (json['totalInvested'] as num).toDouble(),
      currentValue: (json['currentValue'] as num).toDouble(),
    );

Map<String, dynamic> _$SipPlanToJson(_SipPlan instance) => <String, dynamic>{
      'id': instance.id,
      'fundName': instance.fundName,
      'monthlyAmount': instance.monthlyAmount,
      'startDate': instance.startDate.toIso8601String(),
      'endDate': instance.endDate?.toIso8601String(),
      'monthsCompleted': instance.monthsCompleted,
      'totalMonths': instance.totalMonths,
      'status': instance.status,
      'totalInvested': instance.totalInvested,
      'currentValue': instance.currentValue,
    };

_Goal _$GoalFromJson(Map<String, dynamic> json) => _Goal(
      id: json['id'] as String,
      title: json['title'] as String,
      category: json['category'] as String,
      targetAmount: (json['targetAmount'] as num).toDouble(),
      savedAmount: (json['savedAmount'] as num).toDouble(),
      targetDate: DateTime.parse(json['targetDate'] as String),
      createdDate: DateTime.parse(json['createdDate'] as String),
      status: json['status'] as String,
      suggestedMonthlySavings:
          (json['suggestedMonthlySavings'] as num?)?.toDouble(),
      successProbability: (json['successProbability'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$GoalToJson(_Goal instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'category': instance.category,
      'targetAmount': instance.targetAmount,
      'savedAmount': instance.savedAmount,
      'targetDate': instance.targetDate.toIso8601String(),
      'createdDate': instance.createdDate.toIso8601String(),
      'status': instance.status,
      'suggestedMonthlySavings': instance.suggestedMonthlySavings,
      'successProbability': instance.successProbability,
    };

_Asset _$AssetFromJson(Map<String, dynamic> json) => _Asset(
      id: json['id'] as String,
      type: json['type'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      currentValue: (json['currentValue'] as num).toDouble(),
      valuationDate: DateTime.parse(json['valuationDate'] as String),
      valuationHistory: (json['valuationHistory'] as List<dynamic>)
          .map((e) => AssetValuation.fromJson(e as Map<String, dynamic>))
          .toList(),
      documentUrl: json['documentUrl'] as String?,
    );

Map<String, dynamic> _$AssetToJson(_Asset instance) => <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'name': instance.name,
      'description': instance.description,
      'currentValue': instance.currentValue,
      'valuationDate': instance.valuationDate.toIso8601String(),
      'valuationHistory': instance.valuationHistory,
      'documentUrl': instance.documentUrl,
    };

_AssetValuation _$AssetValuationFromJson(Map<String, dynamic> json) =>
    _AssetValuation(
      value: (json['value'] as num).toDouble(),
      date: DateTime.parse(json['date'] as String),
    );

Map<String, dynamic> _$AssetValuationToJson(_AssetValuation instance) =>
    <String, dynamic>{
      'value': instance.value,
      'date': instance.date.toIso8601String(),
    };

_Liability _$LiabilityFromJson(Map<String, dynamic> json) => _Liability(
      id: json['id'] as String,
      type: json['type'] as String,
      lenderName: json['lenderName'] as String,
      principalAmount: (json['principalAmount'] as num).toDouble(),
      outstandingAmount: (json['outstandingAmount'] as num).toDouble(),
      monthlyEmi: (json['monthlyEmi'] as num).toDouble(),
      interestRate: (json['interestRate'] as num).toDouble(),
      startDate: DateTime.parse(json['startDate'] as String),
      maturityDate: DateTime.parse(json['maturityDate'] as String),
      remainingMonths: (json['remainingMonths'] as num).toInt(),
      status: json['status'] as String,
    );

Map<String, dynamic> _$LiabilityToJson(_Liability instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'lenderName': instance.lenderName,
      'principalAmount': instance.principalAmount,
      'outstandingAmount': instance.outstandingAmount,
      'monthlyEmi': instance.monthlyEmi,
      'interestRate': instance.interestRate,
      'startDate': instance.startDate.toIso8601String(),
      'maturityDate': instance.maturityDate.toIso8601String(),
      'remainingMonths': instance.remainingMonths,
      'status': instance.status,
    };

_MarketSnapshot _$MarketSnapshotFromJson(Map<String, dynamic> json) =>
    _MarketSnapshot(
      sensexValue: json['sensexValue'] as String,
      sensexChange: (json['sensexChange'] as num).toDouble(),
      sensexChangePercent: (json['sensexChangePercent'] as num).toDouble(),
      niftyValue: json['niftyValue'] as String,
      niftyChange: (json['niftyChange'] as num).toDouble(),
      niftyChangePercent: (json['niftyChangePercent'] as num).toDouble(),
      bankNiftyValue: json['bankNiftyValue'] as String,
      bankNiftyChange: (json['bankNiftyChange'] as num).toDouble(),
      bankNiftyChangePercent:
          (json['bankNiftyChangePercent'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
      sectorIndices: (json['sectorIndices'] as List<dynamic>)
          .map((e) => IndexData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MarketSnapshotToJson(_MarketSnapshot instance) =>
    <String, dynamic>{
      'sensexValue': instance.sensexValue,
      'sensexChange': instance.sensexChange,
      'sensexChangePercent': instance.sensexChangePercent,
      'niftyValue': instance.niftyValue,
      'niftyChange': instance.niftyChange,
      'niftyChangePercent': instance.niftyChangePercent,
      'bankNiftyValue': instance.bankNiftyValue,
      'bankNiftyChange': instance.bankNiftyChange,
      'bankNiftyChangePercent': instance.bankNiftyChangePercent,
      'timestamp': instance.timestamp.toIso8601String(),
      'sectorIndices': instance.sectorIndices,
    };

_IndexData _$IndexDataFromJson(Map<String, dynamic> json) => _IndexData(
      name: json['name'] as String,
      value: (json['value'] as num).toDouble(),
      change: (json['change'] as num).toDouble(),
      changePercent: (json['changePercent'] as num).toDouble(),
    );

Map<String, dynamic> _$IndexDataToJson(_IndexData instance) =>
    <String, dynamic>{
      'name': instance.name,
      'value': instance.value,
      'change': instance.change,
      'changePercent': instance.changePercent,
    };

_StockAnalysis _$StockAnalysisFromJson(Map<String, dynamic> json) =>
    _StockAnalysis(
      symbol: json['symbol'] as String,
      companyName: json['companyName'] as String,
      currentPrice: (json['currentPrice'] as num).toDouble(),
      priceChange: (json['priceChange'] as num).toDouble(),
      priceChangePercent: (json['priceChangePercent'] as num).toDouble(),
      pe: (json['pe'] as num).toDouble(),
      pb: (json['pb'] as num).toDouble(),
      marketCap: (json['marketCap'] as num).toDouble(),
      sector: json['sector'] as String,
      industry: json['industry'] as String,
      sentiment: json['sentiment'] as String,
      priceHistory: (json['priceHistory'] as List<dynamic>)
          .map((e) => StockPricePoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      topNews:
          (json['topNews'] as List<dynamic>).map((e) => e as String).toList(),
      recommendation: json['recommendation'] as String,
      explainableReason: json['explainableReason'] as String,
      isFitForProfile: json['isFitForProfile'] as bool,
    );

Map<String, dynamic> _$StockAnalysisToJson(_StockAnalysis instance) =>
    <String, dynamic>{
      'symbol': instance.symbol,
      'companyName': instance.companyName,
      'currentPrice': instance.currentPrice,
      'priceChange': instance.priceChange,
      'priceChangePercent': instance.priceChangePercent,
      'pe': instance.pe,
      'pb': instance.pb,
      'marketCap': instance.marketCap,
      'sector': instance.sector,
      'industry': instance.industry,
      'sentiment': instance.sentiment,
      'priceHistory': instance.priceHistory,
      'topNews': instance.topNews,
      'recommendation': instance.recommendation,
      'explainableReason': instance.explainableReason,
      'isFitForProfile': instance.isFitForProfile,
    };

_StockPricePoint _$StockPricePointFromJson(Map<String, dynamic> json) =>
    _StockPricePoint(
      date: DateTime.parse(json['date'] as String),
      price: (json['price'] as num).toDouble(),
      open: (json['open'] as num).toDouble(),
      high: (json['high'] as num).toDouble(),
      low: (json['low'] as num).toDouble(),
      volume: (json['volume'] as num).toInt(),
    );

Map<String, dynamic> _$StockPricePointToJson(_StockPricePoint instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'price': instance.price,
      'open': instance.open,
      'high': instance.high,
      'low': instance.low,
      'volume': instance.volume,
    };

_MarketTrend _$MarketTrendFromJson(Map<String, dynamic> json) => _MarketTrend(
      title: json['title'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      sentiment: json['sentiment'] as String,
      recommendation: json['recommendation'] as String,
      impactScore: (json['impactScore'] as num).toDouble(),
      date: DateTime.parse(json['date'] as String),
      source: json['source'] as String?,
    );

Map<String, dynamic> _$MarketTrendToJson(_MarketTrend instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': instance.description,
      'category': instance.category,
      'sentiment': instance.sentiment,
      'recommendation': instance.recommendation,
      'impactScore': instance.impactScore,
      'date': instance.date.toIso8601String(),
      'source': instance.source,
    };

_Insight _$InsightFromJson(Map<String, dynamic> json) => _Insight(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      confidence: (json['confidence'] as num).toDouble(),
      actionable: json['actionable'] as String,
      explanation: json['explanation'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>,
      generatedAt: DateTime.parse(json['generatedAt'] as String),
    );

Map<String, dynamic> _$InsightToJson(_Insight instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'category': instance.category,
      'confidence': instance.confidence,
      'actionable': instance.actionable,
      'explanation': instance.explanation,
      'metadata': instance.metadata,
      'generatedAt': instance.generatedAt.toIso8601String(),
    };

_Recommendation _$RecommendationFromJson(Map<String, dynamic> json) =>
    _Recommendation(
      id: json['id'] as String,
      title: json['title'] as String,
      category: json['category'] as String,
      summary: json['summary'] as String,
      confidence: (json['confidence'] as num).toDouble(),
      expectedBenefit: json['expectedBenefit'] as String,
      associatedRisk: json['associatedRisk'] as String,
      actionCta: json['actionCta'] as String,
      detailedExplanation: json['detailedExplanation'] as String?,
      isPushable: json['isPushable'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      expiryAt: json['expiryAt'] == null
          ? null
          : DateTime.parse(json['expiryAt'] as String),
    );

Map<String, dynamic> _$RecommendationToJson(_Recommendation instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'category': instance.category,
      'summary': instance.summary,
      'confidence': instance.confidence,
      'expectedBenefit': instance.expectedBenefit,
      'associatedRisk': instance.associatedRisk,
      'actionCta': instance.actionCta,
      'detailedExplanation': instance.detailedExplanation,
      'isPushable': instance.isPushable,
      'createdAt': instance.createdAt.toIso8601String(),
      'expiryAt': instance.expiryAt?.toIso8601String(),
    };

_SpendingAnalysis _$SpendingAnalysisFromJson(Map<String, dynamic> json) =>
    _SpendingAnalysis(
      currentMonthTotal: (json['currentMonthTotal'] as num).toDouble(),
      previousMonthTotal: (json['previousMonthTotal'] as num).toDouble(),
      changePercent: (json['changePercent'] as num).toDouble(),
      categoryBreakdown:
          (json['categoryBreakdown'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
      topCategories: (json['topCategories'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      recurringTransactions: (json['recurringTransactions'] as List<dynamic>)
          .map((e) => RecurringTransaction.fromJson(e as Map<String, dynamic>))
          .toList(),
      anomalies: (json['anomalies'] as List<dynamic>)
          .map((e) => AnomalyFlag.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SpendingAnalysisToJson(_SpendingAnalysis instance) =>
    <String, dynamic>{
      'currentMonthTotal': instance.currentMonthTotal,
      'previousMonthTotal': instance.previousMonthTotal,
      'changePercent': instance.changePercent,
      'categoryBreakdown': instance.categoryBreakdown,
      'topCategories': instance.topCategories,
      'recurringTransactions': instance.recurringTransactions,
      'anomalies': instance.anomalies,
    };

_RecurringTransaction _$RecurringTransactionFromJson(
        Map<String, dynamic> json) =>
    _RecurringTransaction(
      name: json['name'] as String,
      monthlyAmount: (json['monthlyAmount'] as num).toDouble(),
      category: json['category'] as String,
      monthsDetected: (json['monthsDetected'] as num).toInt(),
    );

Map<String, dynamic> _$RecurringTransactionToJson(
        _RecurringTransaction instance) =>
    <String, dynamic>{
      'name': instance.name,
      'monthlyAmount': instance.monthlyAmount,
      'category': instance.category,
      'monthsDetected': instance.monthsDetected,
    };

_AnomalyFlag _$AnomalyFlagFromJson(Map<String, dynamic> json) => _AnomalyFlag(
      description: json['description'] as String,
      type: json['type'] as String,
      severity: (json['severity'] as num).toDouble(),
    );

Map<String, dynamic> _$AnomalyFlagToJson(_AnomalyFlag instance) =>
    <String, dynamic>{
      'description': instance.description,
      'type': instance.type,
      'severity': instance.severity,
    };

_RiskAssessment _$RiskAssessmentFromJson(Map<String, dynamic> json) =>
    _RiskAssessment(
      id: json['id'] as String,
      action: json['action'] as String,
      riskScore: (json['riskScore'] as num).toDouble(),
      riskLevel: json['riskLevel'] as String,
      riskFactors: (json['riskFactors'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      humanReadableReason: json['humanReadableReason'] as String,
      recommendedAction: json['recommendedAction'] as String,
      assessedAt: DateTime.parse(json['assessedAt'] as String),
    );

Map<String, dynamic> _$RiskAssessmentToJson(_RiskAssessment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'action': instance.action,
      'riskScore': instance.riskScore,
      'riskLevel': instance.riskLevel,
      'riskFactors': instance.riskFactors,
      'humanReadableReason': instance.humanReadableReason,
      'recommendedAction': instance.recommendedAction,
      'assessedAt': instance.assessedAt.toIso8601String(),
    };

_TrustedDevice _$TrustedDeviceFromJson(Map<String, dynamic> json) =>
    _TrustedDevice(
      id: json['id'] as String,
      deviceId: json['deviceId'] as String,
      deviceName: json['deviceName'] as String,
      deviceType: json['deviceType'] as String,
      registeredDate: DateTime.parse(json['registeredDate'] as String),
      lastUsedDate: DateTime.parse(json['lastUsedDate'] as String),
      isTrusted: json['isTrusted'] as bool,
      isCurrentDevice: json['isCurrentDevice'] as bool,
    );

Map<String, dynamic> _$TrustedDeviceToJson(_TrustedDevice instance) =>
    <String, dynamic>{
      'id': instance.id,
      'deviceId': instance.deviceId,
      'deviceName': instance.deviceName,
      'deviceType': instance.deviceType,
      'registeredDate': instance.registeredDate.toIso8601String(),
      'lastUsedDate': instance.lastUsedDate.toIso8601String(),
      'isTrusted': instance.isTrusted,
      'isCurrentDevice': instance.isCurrentDevice,
    };

_SecurityEvent _$SecurityEventFromJson(Map<String, dynamic> json) =>
    _SecurityEvent(
      id: json['id'] as String,
      type: json['type'] as String,
      description: json['description'] as String,
      severity: json['severity'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      deviceId: json['deviceId'] as String?,
      ipAddress: json['ipAddress'] as String?,
      location: json['location'] as String?,
    );

Map<String, dynamic> _$SecurityEventToJson(_SecurityEvent instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'description': instance.description,
      'severity': instance.severity,
      'timestamp': instance.timestamp.toIso8601String(),
      'deviceId': instance.deviceId,
      'ipAddress': instance.ipAddress,
      'location': instance.location,
    };

_OtpAttempt _$OtpAttemptFromJson(Map<String, dynamic> json) => _OtpAttempt(
      id: json['id'] as String,
      purpose: json['purpose'] as String,
      attemptsRemaining: (json['attemptsRemaining'] as num).toInt(),
      lastAttemptTime: DateTime.parse(json['lastAttemptTime'] as String),
      isBlocked: json['isBlocked'] as bool,
      unblockTime: json['unblockTime'] == null
          ? null
          : DateTime.parse(json['unblockTime'] as String),
    );

Map<String, dynamic> _$OtpAttemptToJson(_OtpAttempt instance) =>
    <String, dynamic>{
      'id': instance.id,
      'purpose': instance.purpose,
      'attemptsRemaining': instance.attemptsRemaining,
      'lastAttemptTime': instance.lastAttemptTime.toIso8601String(),
      'isBlocked': instance.isBlocked,
      'unblockTime': instance.unblockTime?.toIso8601String(),
    };

_FraudAlert _$FraudAlertFromJson(Map<String, dynamic> json) => _FraudAlert(
      id: json['id'] as String,
      type: json['type'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      severity: json['severity'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      isAcknowledged: json['isAcknowledged'] as bool,
      actionTaken: json['actionTaken'] as String?,
    );

Map<String, dynamic> _$FraudAlertToJson(_FraudAlert instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'title': instance.title,
      'description': instance.description,
      'severity': instance.severity,
      'createdAt': instance.createdAt.toIso8601String(),
      'isAcknowledged': instance.isAcknowledged,
      'actionTaken': instance.actionTaken,
    };

_Notification _$NotificationFromJson(Map<String, dynamic> json) =>
    _Notification(
      id: json['id'] as String,
      type: json['type'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      deeplink: json['deeplink'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      isRead: json['isRead'] as bool,
      priority: json['priority'] as String,
    );

Map<String, dynamic> _$NotificationToJson(_Notification instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'title': instance.title,
      'body': instance.body,
      'deeplink': instance.deeplink,
      'createdAt': instance.createdAt.toIso8601String(),
      'isRead': instance.isRead,
      'priority': instance.priority,
    };

_TaxSummary _$TaxSummaryFromJson(Map<String, dynamic> json) => _TaxSummary(
      totalIncome: (json['totalIncome'] as num).toDouble(),
      taxableIncome: (json['taxableIncome'] as num).toDouble(),
      estimatedTax: (json['estimatedTax'] as num).toDouble(),
      opportunities: (json['opportunities'] as List<dynamic>)
          .map((e) => TaxSavingOpportunity.fromJson(e as Map<String, dynamic>))
          .toList(),
      documents:
          (json['documents'] as List<dynamic>).map((e) => e as String).toList(),
      calculatedAt: DateTime.parse(json['calculatedAt'] as String),
    );

Map<String, dynamic> _$TaxSummaryToJson(_TaxSummary instance) =>
    <String, dynamic>{
      'totalIncome': instance.totalIncome,
      'taxableIncome': instance.taxableIncome,
      'estimatedTax': instance.estimatedTax,
      'opportunities': instance.opportunities,
      'documents': instance.documents,
      'calculatedAt': instance.calculatedAt.toIso8601String(),
    };

_TaxSavingOpportunity _$TaxSavingOpportunityFromJson(
        Map<String, dynamic> json) =>
    _TaxSavingOpportunity(
      name: json['name'] as String,
      potentialSavings: (json['potentialSavings'] as num).toDouble(),
      description: json['description'] as String,
      section: json['section'] as String,
    );

Map<String, dynamic> _$TaxSavingOpportunityToJson(
        _TaxSavingOpportunity instance) =>
    <String, dynamic>{
      'name': instance.name,
      'potentialSavings': instance.potentialSavings,
      'description': instance.description,
      'section': instance.section,
    };

_ChatMessage _$ChatMessageFromJson(Map<String, dynamic> json) => _ChatMessage(
      id: json['id'] as String,
      sessionId: json['sessionId'] as String,
      text: json['text'] as String,
      role: json['role'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      sourceReferences: json['sourceReferences'] as String?,
      isSensitiveDataMasked: json['isSensitiveDataMasked'] as bool,
    );

Map<String, dynamic> _$ChatMessageToJson(_ChatMessage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sessionId': instance.sessionId,
      'text': instance.text,
      'role': instance.role,
      'timestamp': instance.timestamp.toIso8601String(),
      'sourceReferences': instance.sourceReferences,
      'isSensitiveDataMasked': instance.isSensitiveDataMasked,
    };

_SupportTicket _$SupportTicketFromJson(Map<String, dynamic> json) =>
    _SupportTicket(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      priority: json['priority'] as String,
      status: json['status'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      resolution: json['resolution'] as String?,
      attachments: (json['attachments'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$SupportTicketToJson(_SupportTicket instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'category': instance.category,
      'priority': instance.priority,
      'status': instance.status,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'resolution': instance.resolution,
      'attachments': instance.attachments,
    };

_CorporateProfile _$CorporateProfileFromJson(Map<String, dynamic> json) =>
    _CorporateProfile(
      id: json['id'] as String,
      companyName: json['companyName'] as String,
      cin: json['cin'] as String,
      gstNumber: json['gstNumber'] as String,
      industry: json['industry'] as String,
      annualRevenue: (json['annualRevenue'] as num).toDouble(),
      employeeCount: (json['employeeCount'] as num).toInt(),
      registrationDate: DateTime.parse(json['registrationDate'] as String),
    );

Map<String, dynamic> _$CorporateProfileToJson(_CorporateProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'companyName': instance.companyName,
      'cin': instance.cin,
      'gstNumber': instance.gstNumber,
      'industry': instance.industry,
      'annualRevenue': instance.annualRevenue,
      'employeeCount': instance.employeeCount,
      'registrationDate': instance.registrationDate.toIso8601String(),
    };

_CorporateCashFlowSummary _$CorporateCashFlowSummaryFromJson(
        Map<String, dynamic> json) =>
    _CorporateCashFlowSummary(
      monthlyInflow: (json['monthlyInflow'] as num).toDouble(),
      monthlyOutflow: (json['monthlyOutflow'] as num).toDouble(),
      netCashFlow: (json['netCashFlow'] as num).toDouble(),
      projectedCashflow: (json['projectedCashflow'] as num).toDouble(),
      calculatedAt: DateTime.parse(json['calculatedAt'] as String),
    );

Map<String, dynamic> _$CorporateCashFlowSummaryToJson(
        _CorporateCashFlowSummary instance) =>
    <String, dynamic>{
      'monthlyInflow': instance.monthlyInflow,
      'monthlyOutflow': instance.monthlyOutflow,
      'netCashFlow': instance.netCashFlow,
      'projectedCashflow': instance.projectedCashflow,
      'calculatedAt': instance.calculatedAt.toIso8601String(),
    };

_TeamMember _$TeamMemberFromJson(Map<String, dynamic> json) => _TeamMember(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      role: json['role'] as String,
      permissions: (json['permissions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      addedDate: DateTime.parse(json['addedDate'] as String),
      isActive: json['isActive'] as bool,
    );

Map<String, dynamic> _$TeamMemberToJson(_TeamMember instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'role': instance.role,
      'permissions': instance.permissions,
      'addedDate': instance.addedDate.toIso8601String(),
      'isActive': instance.isActive,
    };
