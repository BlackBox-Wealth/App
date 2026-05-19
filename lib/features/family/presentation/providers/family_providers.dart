import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dartz/dartz.dart';
import 'package:WealthVault/core/errors/failures.dart';
import 'package:WealthVault/features/main_functionality/accounts/presentation/providers/accounts_provider.dart';
import '../../data/datasources/family_remote_datasource.dart';
import '../../data/repositories/family_repository_impl.dart';
import '../../domain/entities/family.dart';
import '../../domain/repositories/family_repository.dart';

final familyRemoteDataSourceProvider = Provider<FamilyRemoteDataSource>((ref) {
  return FamilyRemoteDataSourceImpl(ref.watch(httpClientProvider));
});

final familyRepositoryProvider = Provider<FamilyRepository>((ref) {
  return FamilyRepositoryImpl(
    remoteDataSource: ref.watch(familyRemoteDataSourceProvider),
  );
});

// ─── My Family ────────────────────────────────────────────────────────────────

final myFamilyProvider = FutureProvider.autoDispose<dynamic>((ref) async {
  final repo = ref.watch(familyRepositoryProvider);
  final result = await repo.getMyFamily();
  return result.fold((f) => throw AppException(f), (data) => data);
});

// ─── Pending Invitations ──────────────────────────────────────────────────────

final pendingInvitationsProvider =
    FutureProvider.autoDispose<dynamic>((ref) async {
  final repo = ref.watch(familyRepositoryProvider);
  final result = await repo.getPendingInvitations();
  return result.fold((f) => throw AppException(f), (data) => data);
});

// ─── Family Actions Notifier ──────────────────────────────────────────────────

class FamilyNotifier extends Notifier<void> {
  late FamilyRepository _repo;

  @override
  void build() {
    _repo = ref.watch(familyRepositoryProvider);
  }

  Future<Either<Failure, FamilyInvitation>> inviteMember(
      String inviteeEmail) async {
    final result = await _repo.inviteMember(inviteeEmail);
    if (result.isRight()) ref.invalidate(pendingInvitationsProvider);
    return result;
  }

  Future<Either<Failure, dynamic>> respondToInvitation({
    required String invitationId,
    required String action,
  }) async {
    final result = await _repo.respondToInvitation(
      invitationId: invitationId,
      action: action,
    );
    if (result.isRight()) {
      ref.invalidate(pendingInvitationsProvider);
      ref.invalidate(myFamilyProvider);
    }
    return result;
  }

  Future<Either<Failure, dynamic>> setSpendingLimit({
    required String memberUserId,
    required double spendingLimit,
  }) async {
    return _repo.setSpendingLimit(
      memberUserId: memberUserId,
      spendingLimit: spendingLimit,
    );
  }

  Future<Either<Failure, dynamic>> removeMember(String memberUserId) async {
    final result = await _repo.removeMember(memberUserId);
    if (result.isRight()) ref.invalidate(myFamilyProvider);
    return result;
  }
}

final familyNotifierProvider = NotifierProvider<FamilyNotifier, void>(
  () => FamilyNotifier(),
);
