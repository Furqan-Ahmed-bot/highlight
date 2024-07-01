import 'dart:io';
import 'package:highlight/features/business/business_create_profile/state/business_create_profile_state.dart';
import 'package:highlight/repository/business_profile_repository.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessCreateProfileProvider
    extends StateNotifier<BusinessCreateProfileState> {
  final BuisnessProfileRepository repo;
  BusinessCreateProfileProvider({required this.repo})
      : super(BusinessCreateProfileState());

  void setDob(DateTime dob) {
    state = state.copyWith(dob: dob);
  }

  void setProfilePicture(File image) {
    state = state.copyWith(profilePicture: image);
  }

  void setIndustry(String industry) {
    state = state.copyWith(selectedIndustry: industry);
  }

  Future<void> createProfile(BuildContext context, data) async {
    Utils.loader(context);
    List<Future<void>> futures = [repo.uploadProfileInfo(data)];
    // if (state.profilePicture != null) {
    //   futures.add(repo.uploadProfilePicture(state.profilePicture!));
    // }

    await Future.wait(futures).then((value) {
      G.Log(value);
      Navigator.pop(context);
      Navigator.popAndPushNamed(
        context,
        RouteName.businessCreateProfileBusinessInfo,
      );
      Utils.successBar(
        context: context,
        message: AppStrings.profileUpdatedSuccess,
      );
    }).onError((error, stackTrace) {
      G.Log(error);
      Navigator.pop(context);
      Utils.errorSnack(
        context: context,
        message: error.toString(),
      );
    });
  }

  Future<void> uploadBusinessInfo(BuildContext context, data) async {
    Utils.loader(context);

    await repo.uploadBusinessInfo(data).then((value) {
      G.Log(value);
      Navigator.pushNamedAndRemoveUntil(
        context,
        RouteName.businessMainHome,
        (route) => false,
      );
      Utils.successBar(
        context: context,
        message: AppStrings.profileUpdatedSuccess,
      );
    }).onError((error, stackTrace) {
      G.Log(error);
      Navigator.pop(context);
      Utils.errorSnack(
        context: context,
        message: error.toString(),
      );
    });
  }
}

final AutoDisposeStateNotifierProvider<BusinessCreateProfileProvider,
        BusinessCreateProfileState> businessCreateProfileProvider =
    AutoDisposeStateNotifierProvider<BusinessCreateProfileProvider,
        BusinessCreateProfileState>(
  (ref) => BusinessCreateProfileProvider(
    repo: BuisnessProfileRepository(),
  ),
);
