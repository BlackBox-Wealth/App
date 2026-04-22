import 'package:dartz/dartz.dart';
import 'package:WealthVault/core/errors/failures.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/data/datasources/wealth_actions_local_datasource.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/data/datasources/wealth_actions_remote_datasource.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/data/models/wealth_action_model.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/domain/entities/wealth_action.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/domain/repositories/wealth_actions_repository.dart';

/// Concrete implementation of WealthActionsRepository
class WealthActionsRepositoryImpl implements WealthActionsRepository {
  final WealthActionsRemoteDataSource remoteDataSource;
  final WealthActionsLocalDataSource localDataSource;

  WealthActionsRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<WealthAction>>> getRecommendedActions({
    required String userId,
  }) async {
    try {
      // Try to get from remote first
      final remoteActions = await remoteDataSource.getRecommendedActions(
        userId,
      );

      // Cache the results
      await localDataSource.cacheRecommendations(userId, remoteActions);

      // Convert to domain entities
      final actions = remoteActions
          .map((model) => model.toDomainEntity())
          .toList();
      return Right(actions);
    } catch (e) {
      // Fallback to cache on error
      try {
        final cachedActions = await localDataSource.getCachedRecommendations(
          userId,
        );
        if (cachedActions != null) {
          final actions = cachedActions
              .map((model) => model.toDomainEntity())
              .toList();
          return Right(actions);
        }
      } catch (_) {}

      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<WealthAction>>> getActionsByCategory({
    required String userId,
    required String category,
  }) async {
    try {
      final actions = await remoteDataSource.getActionsByCategory(
        userId,
        category,
      );
      final domainActions = actions
          .map((model) => model.toDomainEntity())
          .toList();
      return Right(domainActions);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<WealthAction>>> getTopPriorityActions({
    required String userId,
    required int limit,
  }) async {
    try {
      final actions = await remoteDataSource.getTopPriorityActions(
        userId,
        limit,
      );
      final domainActions = actions
          .map((model) => model.toDomainEntity())
          .toList();
      return Right(domainActions);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateActionStatus({
    required String userId,
    required String actionId,
    required String newStatus,
  }) async {
    try {
      await remoteDataSource.updateActionStatus(userId, actionId, newStatus);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> dismissAction({
    required String userId,
    required String actionId,
  }) async {
    try {
      await remoteDataSource.dismissAction(userId, actionId);

      // Also remove from cache
      await localDataSource.removeActionFromCache(userId, actionId);

      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<WealthAction>>> getCompletedActions({
    required String userId,
  }) async {
    try {
      final actions = await remoteDataSource.getCompletedActions(userId);
      final domainActions = actions
          .map((model) => model.toDomainEntity())
          .toList();
      return Right(domainActions);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<WealthAction>>> generateRecommendations({
    required String userId,
  }) async {
    try {
      final actions = await remoteDataSource.generateRecommendations(userId);

      // Cache the newly generated recommendations
      await localDataSource.cacheRecommendations(userId, actions);

      final domainActions = actions
          .map((model) => model.toDomainEntity())
          .toList();
      return Right(domainActions);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
