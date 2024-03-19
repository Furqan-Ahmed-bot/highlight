import 'dart:io';

class FeedbackState {
  final List<File?>? feedbackImages;
  FeedbackState({
    this.feedbackImages = const [],
  });

  FeedbackState copyWith({
    List<File?>? feedbackImages,
    }) {
    return FeedbackState(
      feedbackImages: feedbackImages ?? this.feedbackImages,
         );
  }
}
