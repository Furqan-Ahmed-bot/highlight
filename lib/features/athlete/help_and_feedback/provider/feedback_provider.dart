// ignore_for_file: unnecessary_brace_in_string_interps, avoid_print, unused_element, prefer_final_fields, unused_field, unused_local_variable

import 'dart:io';

import 'package:highlight/features/athlete/help_and_feedback/state/feedback_state.dart';
import 'package:highlight/resources/basic_export.dart';


class FeedBackStateProvider extends StateNotifier<FeedbackState> {
  FeedBackStateProvider() : super(FeedbackState());

    BaseApiServices apiServices = NetworkApiService();


   bool _isLoading = false;

   

  bool get isLoading => _isLoading;
    void setLoading(bool value) {
    _isLoading = value;
    state = state.copyWith(); 
  }
   
    bool _isFeedbackCreate = false;
     bool get isFeedbackCreate => _isFeedbackCreate;
    void setFeedBackLoader(bool value) {
    _isFeedbackCreate = value;
    state = state.copyWith(); 
  }
   
 List<File?> currentImages = [];
  addImages({
   required List<File?> feedbackImages,
  }) {
     currentImages = [...state.feedbackImages!];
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
   Future<void> uploadImagesSequentially() async {
    setLoading(true); 
    for (var image in currentImages) {
      if (image != null) {
        try {
          bool success = await uploadImage('', image);
          if (!success) {  
            break;
          }
        } catch (e) {
          G.Log(e);
       
        }
        finally {
         
           
        }
      }
    }
  }
  List urls = [];
  Future<bool> uploadImage(data, File file) async {
   
    try {
      final response = await apiServices.getPostMulitpartApiResponse(
        AppUrl.uploadFeedBackImages, // Your backend API endpoint
          {},
       
        files: [file],
        key: "image",
        withHeader: true,
      );
      print(response);
      urls.add({
        'path' : response['data']['Key']
      });
      print('Urls ${urls}');
      return  response['status']['success'];
    } on Exception catch (e) {
      G.Log(e);
    
      return false;
    }

  
  }


  Future<dynamic> createFeedBack(dynamic data , context) async {

     var bodydata= {
         'subject' : data['subject'],
          'description' : data['description'],
         
     }; 


     if(urls.isNotEmpty){
       bodydata['images'] = urls;
     }
     setFeedBackLoader(true);
    try {
      final response = await apiServices.getPostApiResponse(
        AppUrl.createfeedback,
        bodydata,
        withHeader: true,
      ); 

      if(response['status']['success'] == true){

         setFeedBackLoader(false);
              CustomDialog.successDialog(
            context,
            buttonText: AppStrings.goBack,
            subTitle: AppStrings.feedbackSubmitted,
            onTap: () => Navigator.popUntil(context, (route) => route.isFirst),
          );


          urls.clear();
         
      } 
      return response;
    } on Exception catch (e) {
       urls.clear();

       setFeedBackLoader(true);
      G.Log(e);
      rethrow;
    }
      finally{
       setLoading(false);
    }
  }
}



final AutoDisposeStateNotifierProvider<FeedBackStateProvider, FeedbackState>
    feedbackStateNotifier =
    AutoDisposeStateNotifierProvider<FeedBackStateProvider, FeedbackState>(
        (ref) => FeedBackStateProvider());
