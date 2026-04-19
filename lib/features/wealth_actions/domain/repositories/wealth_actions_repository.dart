import 'package:dartz/dartz.dart';
import 'package:secure_wealth_guardian/core/errors/failures.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/domain/entities/wealth_action.dart';

/// Abstract repository interface for wealth building action recommendations
abstract class WealthActionsRepository {
  /// Get all recommended actions for a user
  Future<Either<Failure, List<WealthAction>>> getRecommendedActions({
    required String userId,
  });

  /// Get actions by category
  Future<Either<Failure, List<WealthAction>>> getActionsByCategory({
    required String userId,
    required String category,
  });

  /// Get top priority actions (usually top 5)
  Future<Either<Failure, List<WealthAction>>> getTopPriorityActions({
    required String userId,
    required int limit,
  });

  /// Update action status (e.g., mark as completed)
  Future<Either<Failure, void>> updateActionStatus({
    required String userId,
    required String actionId,
    required String newStatus,
  });

  /// Dismiss an action
  Future<Either<Failure, void>> dismissAction({
    required String userId,
    required String actionId,
  });

  /// Get completed actions for user profile/history
  Future<Either<Failure, List<WealthAction>>> getCompletedActions({
    required String userId,
  });

  /// Generate new recommendations based on latest data
  Future<Either<Failure, List<WealthAction>>> generateRecommendations({
    required String userId,
  });
}
