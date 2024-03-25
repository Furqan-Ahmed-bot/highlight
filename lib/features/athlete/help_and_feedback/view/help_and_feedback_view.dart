import 'package:highlight/features/athlete/help_and_feedback/provider/feedback_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class HelpAndFeedbackView extends StatelessWidget {
  HelpAndFeedbackView({super.key});

  final TextEditingController msgController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return Scaffold(
      appBar: CustomAppBar.auth(
        context,
        title: AppStrings.helpNFeedback,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 0.055.sw, vertical: 34.h),
        children: [
          AuthTextField(
            hint: AppStrings.subject,
          ),
          16.h.verticalSpace,
          AuthTextField(
            controller: msgController,
            hint: AppStrings.typeYourMessageHere,
            radius: 7.r,
            minLine: 10,
            maxLine: 10,
          ),
          32.h.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.addPhotos,
                style: textStyles.labelLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          20.h.verticalSpace,
          SizedBox(
            height: 0.3.sh,
            width: 1.sw,
            child: Consumer(builder: (_, ref, c) {
              final media = ref.watch(feedbackStateNotifier).feedbackImages;
              final mediaController = ref.read(feedbackStateNotifier.notifier);
              return GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      mainAxisExtent: 117),
                  itemCount: media!.length >= 6 ? 6 : media.length + 1,
                  itemBuilder: (_, i) {
                    if (i == media.length) {
                      return CustomImages.addImageBox(context, () async {
                        HelperFuctions.pickImages().then((value) {
                          if (value.isNotEmpty) {
                            mediaController.addImages(feedbackImages: value);
                          }
                        }).catchError((e) => G.Log(e));
                      });
                    } else {
                      return CustomImages.imageBox(
                        context,
                        // onDelete: () => mediaController.removeImage(index: i),
                        image: media[i],
                      );
                    }
                  });
            }),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          left: 0.055.sw,
          right: 0.055.sw,
          bottom: 0.035.sh,
          top: 0.016.sh,
        ),
        child: CustomTextButton(
          onTap: () => CustomDialog.successDialog(
            context,

            buttonText: AppStrings.goBack,
            subTitle: AppStrings.feedbackSubmitted,
            onTap: () =>  Navigator.popUntil(context, (route) => route.isFirst),
            )
             ,
          text: AppStrings.submit,
          bgColor: colors.primary,
        ),
      ),
    );
  }
}
