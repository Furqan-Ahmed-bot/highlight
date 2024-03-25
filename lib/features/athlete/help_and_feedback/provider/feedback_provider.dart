import 'dart:io';

import 'package:highlight/features/athlete/help_and_feedback/state/feedback_state.dart';
import 'package:highlight/resources/basic_export.dart';


class FeedBackStateProvider extends StateNotifier<FeedbackState> {
  FeedBackStateProvider() : super(FeedbackState());

  

  addImages({
   required List<File?> feedbackImages,
  }) {
      List<File?> currentImages = [...state.feedbackImages!];
      currentImages.addAll(feedbackImages);
      state = state.copyWith(feedbackImages: currentImages);
    
  }
  removeImage({
    File? feedbackImage,
  }) {
    if (feedbackImage != null) {
      List<File?> currentImages = [...state.feedbackImages!];
      currentImages.remove(feedbackImage);
      state = state.copyWith(feedbackImages: currentImages);
    }
  }
}

final StateNotifierProvider<FeedBackStateProvider, FeedbackState>
    feedbackStateNotifier =
    StateNotifierProvider<FeedBackStateProvider, FeedbackState>(
        (ref) => FeedBackStateProvider());
