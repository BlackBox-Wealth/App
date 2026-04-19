import 'package:dartz/dartz.dart';
import 'package:secure_wealth_guardian/core/errors/failures.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/domain/entities/wealth_action.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/domain/repositories/wealth_actions_repository.dart';

/// Get all recommended wealth building actions
class GetRecommendedActions {
  final WealthActionsRepository repository;

  GetRecommendedActions(this.repository);

  Future<Either<Failure, List<WealthAction>>> call({
    required String userId,
  }) {
    return repository.getRecommendedActions(userId: userId);
  }
}

/// Get wealth actions by category
class GetActionsByCategory {
  final WealthActionsRepository repository;

  GetActionsByCategory(this.repository);

  Future<Either<Failure, List<WealthAction>>> call({
    required String userId,
    required String category,
  }) {
    return repository.getActionsByCategory(
      userId: userId,
      category: category,
    );
  }
}

/// Get top priority actions
class GetTopPriorityActions {
  final WealthActionsRepository repository;

  GetTopPriorityActions(this.repository);

  Future<Either<Failure, List<WealthAction>>> call({
    required String userId,
    int limit = 5,
  }) {
    return repository.getTopPriorityActions(
      userId: userId,
      limit: limit,
    );
  }
}

/// Update action status
class UpdateActionStatus {
  final WealthActionsRepository repository;

  UpdateActionStatus(this.repository);

  Future<Either<Failure, void>> call({
    required String userId,
    required String actionId,
    required String newStatus,
  }) {
    return repository.updateActionStatus(
      userId: userId,
      actionId: actionId,
      newStatus: newStatus,
    );
  }
}

/// Dismiss an action
class DismissAction {
  final WealthActionsRepository repository;

  DismissAction(this.repository);

  Future<Either<Failure, void>> call({
    required String userId,
    required String actionId,
  }) {
    return repository.dismissAction(
      userId: userId,
      actionId: actionId,
    );
  }
}

/// Generate new recommendations
class GenerateRecommendations {
  final WealthActionsRepository repository;

  GenerateRecommendations(this.repository);

  Future<Either<Failure, List<WealthAction>>> call({
    required String userId,
  }) {
    return repository.generateRecommendations(userId: userId);
  }
}
