import 'package:dartz/dartz.dart';
import 'package:WealthVault/core/errors/failures.dart';
import '../entities/family.dart';

abstract class FamilyRepository {
  Future<Either<Failure, FamilyInvitation>> inviteMember(String inviteeEmail);
  Future<Either<Failure, dynamic>> respondToInvitation({
    required String invitationId,
    required String action,
  });
  Future<Either<Failure, dynamic>> setSpendingLimit({
    required String memberUserId,
    required double spendingLimit,
  });
  Future<Either<Failure, dynamic>> getMyFamily();
  Future<Either<Failure, dynamic>> getPendingInvitations();
  Future<Either<Failure, dynamic>> removeMember(String memberUserId);
}
