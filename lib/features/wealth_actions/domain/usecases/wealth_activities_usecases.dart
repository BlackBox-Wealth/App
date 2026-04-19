import 'package:dartz/dartz.dart';
import 'package:secure_wealth_guardian/core/errors/failure.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/domain/entities/wealth_activity.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/domain/repositories/wealth_activities_repository.dart';

/// Get all activities for a user
class GetActivities {
  final WealthActivitiesRepository repository;

  GetActivities(this.repository);

  Future<Either<Failure, List<WealthActivity>>> call({required String userId}) {
    return repository.getActivities(userId);
  }
}

/// Get activities by type (e.g., 'sip_setup', 'spending_optimization')
class GetActivitiesByType {
  final WealthActivitiesRepository repository;

  GetActivitiesByType(this.repository);

  Future<Either<Failure, List<WealthActivity>>> call({
    required String userId,
    required String type,
  }) {
    return repository.getActivitiesByType(userId, type);
  }
}

/// Get in-progress activities
class GetInProgressActivities {
  final WealthActivitiesRepository repository;

  GetInProgressActivities(this.repository);

  Future<Either<Failure, List<WealthActivity>>> call({required String userId}) {
    return repository.getInProgressActivities(userId);
  }
}

/// Create a new activity
class CreateActivity {
  final WealthActivitiesRepository repository;

  CreateActivity(this.repository);

  Future<Either<Failure, WealthActivity>> call({
    required WealthActivity activity,
  }) {
    return repository.createActivity(activity);
  }
}

/// Update an activity step
class UpdateActivityStep {
  final WealthActivitiesRepository repository;

  UpdateActivityStep(this.repository);

  Future<Either<Failure, WealthActivity>> call({
    required String activityId,
    required int stepIndex,
    required Map<String, dynamic> stepData,
  }) {
    return repository.updateActivityStep(activityId, stepIndex, stepData);
  }
}

/// Complete an activity
class CompleteActivity {
  final WealthActivitiesRepository repository;

  CompleteActivity(this.repository);

  Future<Either<Failure, WealthActivity>> call({required String activityId}) {
    return repository.completeActivity(activityId);
  }
}

/// Abandon an activity
class AbandonActivity {
  final WealthActivitiesRepository repository;

  AbandonActivity(this.repository);

  Future<Either<Failure, WealthActivity>> call({required String activityId}) {
    return repository.abandonActivity(activityId);
  }
}

/// Get activity progress
class GetActivityProgress {
  final WealthActivitiesRepository repository;

  GetActivityProgress(this.repository);

  Future<Either<Failure, ActivityProgress>> call({
    required String activityId,
  }) {
    return repository.getActivityProgress(activityId);
  }
}

/// Get recommended activities
class GetRecommendedActivities {
  final WealthActivitiesRepository repository;

  GetRecommendedActivities(this.repository);

  Future<Either<Failure, List<WealthActivity>>> call({
    required String userId,
  }) {
    return repository.getRecommendedActivities(userId);
  }
}
