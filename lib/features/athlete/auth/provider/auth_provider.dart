import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:highlight/features/athlete/auth/state/auth_state.dart';
import 'package:highlight/model/athletic_achievement_model.dart';
import 'package:highlight/utils/app_config.dart';
import 'package:highlight/utils/app_enum.dart';

class AuthProvider extends StateNotifier<AuthState> {
  AuthProvider()
      : super(
          AuthState(
            userType: AppConfig.userType,
            achievements: [
              AthleticAchievment(
                  medals: '2', name: 'Commonwealth Games winner'),
            ],
          ),
        );

  void setProfilePicture(File image) {
    state = state.copyWith(profilePicture: image);
  }

  void setUserType(UserType type) {
    state = state.copyWith(userType: type);
  }

  void setCurrentTab(int currentTabIndex) {
    state = state.copyWith(currentTabIndex: currentTabIndex);
  }

  void toggleIsRemeber() {
    state = state.copyWith(isRemeber: !state.isRemeber);
  }

  void setDob(DateTime dob) {
    state = state.copyWith(dob: dob);
  }

  void setSport(String? selectedSport) {
    if (selectedSport != null) {
      state = state.copyWith(selectedSport: selectedSport);
    }
  }

  void setYear(String? selectedYear) {
    if (selectedYear != null) {
      state = state.copyWith(selectedYear: selectedYear);
    }
  }

  void addAchievement({required String name, required String medals}) {
    List<AthleticAchievment> _achievement = [...state.achievements];
    _achievement.add(
      AthleticAchievment(
        medals: medals,
        name: name,
      ),
    );
    state = state.copyWith(achievements: _achievement);
  }

  void removeAchievement(int index) {
    List<AthleticAchievment> _achievement = [...state.achievements];
    _achievement.removeAt(index);
    state = state.copyWith(achievements: _achievement);
  }

  void addResume(File file) {
    state = state.copyWith(
      resume: file,
    );
  }

  void addCoverLetter(File file) {
    state = state.copyWith(
      coverLetter: file,
    );
  }

  void removeResume() {
    state = state.copyWith(
      resume: 'null',
    );
  }

  void removeCoverLetter() {
    state = state.copyWith(
      coverLetter: 'null',
    );
  }

  void addImages({
    required List<File?> files,
  }) {
    List<File?> _files = [...state.media];
    _files.addAll(files);
    state = state.copyWith(media: _files);
  }

  void removeImage({
    int? index,
  }) {
    if (index != null) {
      List<File?> _media = [...state.media];
      _media.removeAt(index);
      state = state.copyWith(media: _media);
    }
  }

  void setOtpFor(OTPFor val) => state = state.copyWith(otpFor: val);
}

final AutoDisposeStateNotifierProvider<AuthProvider, AuthState>
    authProviderNotifier =
    AutoDisposeStateNotifierProvider<AuthProvider, AuthState>(
        (ref) => AuthProvider());
