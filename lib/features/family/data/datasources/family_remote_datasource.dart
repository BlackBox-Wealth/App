import 'package:WealthVault/core/network/http_client.dart';
import 'package:WealthVault/core/network/api_registry.dart';
import '../models/family_model.dart';

abstract class FamilyRemoteDataSource {
  Future<FamilyInvitationModel> inviteMember(String inviteeEmail);
  Future<dynamic> respondToInvitation({
    required String invitationId,
    required String action,
  });
  Future<dynamic> setSpendingLimit({
    required String memberUserId,
    required double spendingLimit,
  });
  Future<dynamic> getMyFamily();
  Future<dynamic> getPendingInvitations();
  Future<dynamic> removeMember(String memberUserId);
}

class FamilyRemoteDataSourceImpl implements FamilyRemoteDataSource {
  final HttpClient _httpClient;

  FamilyRemoteDataSourceImpl(this._httpClient);

  @override
  Future<FamilyInvitationModel> inviteMember(String inviteeEmail) async {
    return _httpClient.post(
      ApiEndpoints.familyInvite,
      data: {'invitee_email': inviteeEmail},
      fromJson: (data) =>
          FamilyInvitationModel.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<dynamic> respondToInvitation({
    required String invitationId,
    required String action,
  }) async {
    return _httpClient.post(
      ApiEndpoints.familyRespond,
      data: {'invitation_id': invitationId, 'action': action},
      fromJson: (data) => data,
    );
  }

  @override
  Future<dynamic> setSpendingLimit({
    required String memberUserId,
    required double spendingLimit,
  }) async {
    return _httpClient.post(
      ApiEndpoints.familySetLimit,
      data: {'member_user_id': memberUserId, 'spending_limit': spendingLimit},
      fromJson: (data) => data,
    );
  }

  @override
  Future<dynamic> getMyFamily() async {
    return _httpClient.get(
      ApiEndpoints.familyMyFamily,
      fromJson: (data) => data,
    );
  }

  @override
  Future<dynamic> getPendingInvitations() async {
    return _httpClient.get(
      ApiEndpoints.familyInvitations,
      fromJson: (data) => data,
    );
  }

  @override
  Future<dynamic> removeMember(String memberUserId) async {
    return _httpClient.delete(
      ApiEndpoints.familyRemoveMember(memberUserId),
      fromJson: (data) => data,
    );
  }
}
