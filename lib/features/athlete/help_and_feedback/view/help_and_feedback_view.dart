// ignore_for_file: prefer_const_constructors, unused_local_variable

import 'package:highlight/features/athlete/help_and_feedback/provider/feedback_provider.dart';
import 'package:highlight/resources/basic_export.dart';

import '../../../business/business_create_job_fragment/provider/get_allsports_provider.dart';

class HelpAndFeedbackView extends ConsumerWidget {
  HelpAndFeedbackView({super.key});
 

  final TextEditingController subjectController = TextEditingController();
  final TextEditingController msgController = TextEditingController();

  @override
  Widget build(BuildContext context , WidgetRef ref) {
       final media = ref.watch(feedbackStateNotifier).feedbackImages;
              final mediaController = ref.read(feedbackStateNotifier.notifier);
              final isLoading = mediaController.isLoading;
           
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.helpNFeedback,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 0.055.sw, vertical: 34.h),
        children: [
          AuthTextField(
            controller: subjectController,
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
                style: context.labelLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          20.h.verticalSpace,
          SizedBox(
            height: 0.3.sh,
            width: 1.sw,
            child: GridView.builder(
             physics: NeverScrollableScrollPhysics(),
               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                   crossAxisCount: 3,
                   crossAxisSpacing: 10,
                   mainAxisSpacing: 10,
                   mainAxisExtent: 117),
               itemCount: media!.length >= 6 ? 6 : media.length + 1,
               itemBuilder: (_, i) {
                 if (i == media.length) {
                   return 
                    // isLoading?
                    // G.loadingWidget(context):
                   CustomImages.addImageBox(context, () async {
                     HelperFuctions.pickImages().then((value) {
                       if (value.isNotEmpty) {
                         mediaController.addImages(feedbackImages: value);
                       }
                     }).catchError((e) => G.Log(e));
                   });
                 } else {
                   return CustomImages.imageBox(
                     context,
                     onDelete: () => mediaController.removeImage( feedbackImage:  media[i]),
                     image: media[i],
                   );
                 }
               }),
          ),
        ],
      ),

    
      bottomNavigationBar:
 
       Padding(
        padding: EdgeInsets.only(
          left: 0.055.sw,
          right: 0.055.sw,
          bottom: 0.035.sh,
          top: 0.016.sh,
        ),
        child:
        // isLoading?
        // Container(color: Colors.white, height: 50, width: 50,):
 
         CustomTextButton(
          loader: isLoading,
          onTap: (){

            if(subjectController.text.isEmpty){
               Utils.warningBar(context: context, message: 'Please Write Subject');
            }
            else if(msgController.text.isEmpty){
               Utils.warningBar(context: context, message: 'Please Write Message');
            }
            else{


                mediaController.uploadImagesSequentially().then((value){
                       var data = {
               'subject' : subjectController.text,
               'description' : msgController.text
            };
         mediaController.createFeedBack(data, context);
                   
                });
            

            }
        
          },
          text: AppStrings.submit,
          bgColor: context.primary,
        ),
      ),
    );
  }
}
