import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/family.dart';

// ignore_for_file: invalid_annotation_target
part 'family_model.freezed.dart';
part 'family_model.g.dart';

@freezed
abstract class FamilyInvitationModel with _$FamilyInvitationModel {
  const FamilyInvitationModel._();

  const factory FamilyInvitationModel({
    required String status,
    @JsonKey(name: 'invitation_id') required String invitationId,
  }) = _FamilyInvitationModel;

  factory FamilyInvitationModel.fromJson(Map<String, dynamic> json) =>
      _$FamilyInvitationModelFromJson(json);

  FamilyInvitation toDomainEntity() =>
      FamilyInvitation(invitationId: invitationId, status: status);
}
