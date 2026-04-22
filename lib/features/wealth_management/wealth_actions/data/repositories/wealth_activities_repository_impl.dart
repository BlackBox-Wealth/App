import 'package:dartz/dartz.dart';
import 'package:WealthVault/core/errors/failures.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/data/datasources/wealth_activities_local_datasource.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/data/datasources/wealth_activities_remote_datasource.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/data/models/wealth_activity_model.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/domain/entities/wealth_activity.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/domain/repositories/wealth_activities_repository.dart';

class WealthActivitiesRepositoryImpl implements WealthActivitiesRepository {
  final WealthActivitiesRemoteDataSource remoteDataSource;
  final WealthActivitiesLocalDataSource localDataSource;

  WealthActivitiesRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<WealthActivity>>> getActivities(
    String userId,
  ) async {
    try {
      final activities = await remoteDataSource.getActivities(userId);
      await localDataSource.cacheActivities(activities);
      return Right(activities.map((m) => m.toDomainEntity()).toList());
    } catch (e) {
      // Fallback to cache
      try {
        final cached = await localDataSource.getCachedActivities(userId);
        return Right(cached.map((m) => m.toDomainEntity()).toList());
      } catch (_) {
        return Left(CacheFailure(message: e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, WealthActivity>> getActivityById(
    String activityId,
  ) async {
    try {
      final activity = await remoteDataSource.getActivityById(activityId);
      await localDataSource.cacheActivity(activity);
      return Right(activity.toDomainEntity());
    } catch (e) {
      // Fallback to cache
      try {
        final cached = await localDataSource.getCachedActivity(activityId);
        if (cached != null) {
          return Right(cached.toDomainEntity());
        }
        return Left(CacheFailure(message: e.toString()));
      } catch (_) {
        return Left(CacheFailure(message: e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<WealthActivity>>> getActivitiesByType(
    String userId,
    String type,
  ) async {
    try {
      final activities = await remoteDataSource.getActivitiesByType(
        userId,
        type,
      );
      await localDataSource.cacheActivities(activities);
      return Right(activities.map((m) => m.toDomainEntity()).toList());
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<WealthActivity>>> getInProgressActivities(
    String userId,
  ) async {
    try {
      final activities = await remoteDataSource.getInProgressActivities(userId);
      await localDataSource.cacheActivities(activities);
      return Right(activities.map((m) => m.toDomainEntity()).toList());
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, WealthActivity>> createActivity(
    WealthActivity activity,
  ) async {
    try {
      final model = WealthActivityModelX.fromEntity(activity);
      final created = await remoteDataSource.createActivity(model);
      await localDataSource.cacheActivity(created);
      return Right(created.toDomainEntity());
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, WealthActivity>> updateActivityStep(
    String activityId,
    int stepIndex,
    Map<String, dynamic> stepData,
  ) async {
    try {
      final updated = await remoteDataSource.updateActivityStep(
        activityId,
        stepIndex,
        stepData,
      );
      await localDataSource.cacheActivity(updated);
      return Right(updated.toDomainEntity());
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, WealthActivity>> completeActivity(
    String activityId,
  ) async {
    try {
      final completed = await remoteDataSource.completeActivity(activityId);
      await localDataSource.cacheActivity(completed);
      return Right(completed.toDomainEntity());
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, WealthActivity>> abandonActivity(
    String activityId,
  ) async {
    try {
      final abandoned = await remoteDataSource.abandonActivity(activityId);
      await localDataSource.cacheActivity(abandoned);
      return Right(abandoned.toDomainEntity());
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ActivityProgress>> getActivityProgress(
    String activityId,
  ) async {
    try {
      // For now, derive progress from activity
      final activityResult = await getActivityById(activityId);
      return activityResult.fold((failure) => Left(failure), (activity) {
        final progress = ActivityProgress(
          activityId: activity.id,
          userId: activity.userId,
          currentStep: activity.currentStepIndex,
          completedSteps: activity.data,
          startedAt: activity.startedAt ?? activity.createdAt,
          lastUpdatedAt: DateTime.now(),
          abandoned: activity.status == 'abandoned',
        );
        return Right(progress);
      });
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<WealthActivity>>> getRecommendedActivities(
    String userId,
  ) async {
    try {
      final activities = await remoteDataSource.getRecommendedActivities(
        userId,
      );
      await localDataSource.cacheActivities(activities);
      return Right(activities.map((m) => m.toDomainEntity()).toList());
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
