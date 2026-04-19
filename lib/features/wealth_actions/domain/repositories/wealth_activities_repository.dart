import 'package:dartz/dartz.dart';
import 'package:secure_wealth_guardian/core/errors/failure.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/domain/entities/wealth_activity.dart';

abstract class WealthActivitiesRepository {
  /// Get all activities for a user
  Future<Either<Failure, List<WealthActivity>>> getActivities(
    String userId,
  );

  /// Get a specific activity
  Future<Either<Failure, WealthActivity>> getActivityById(String activityId);

  /// Get activities by type
  Future<Either<Failure, List<WealthActivity>>> getActivitiesByType(
    String userId,
    String type,
  );

  /// Get in-progress activities
  Future<Either<Failure, List<WealthActivity>>> getInProgressActivities(
    String userId,
  );

  /// Create a new activity
  Future<Either<Failure, WealthActivity>> createActivity(
    WealthActivity activity,
  );

  /// Update activity step and data
  Future<Either<Failure, WealthActivity>> updateActivityStep(
    String activityId,
    int stepIndex,
    Map<String, dynamic> stepData,
  );

  /// Mark activity as completed
  Future<Either<Failure, WealthActivity>> completeActivity(String activityId);

  /// Mark activity as abandoned
  Future<Either<Failure, WealthActivity>> abandonActivity(String activityId);

  /// Get activity progress
  Future<Either<Failure, ActivityProgress>> getActivityProgress(
    String activityId,
  );

  /// Get recommended activities for user
  Future<Either<Failure, List<WealthActivity>>> getRecommendedActivities(
    String userId,
  );
}
