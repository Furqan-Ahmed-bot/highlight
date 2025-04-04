// ignore_for_file: unused_local_variable

import 'package:highlight/features/athlete/athlete_create_profile/provider/athlete_create_profile_provider.dart';
import 'package:highlight/features/athlete/chat/state/chat_state.dart';
import 'package:highlight/resources/basic_export.dart';

class AthleteCreateProfileAttachementView extends StatelessWidget {
  AthleteCreateProfileAttachementView({super.key});
  final TextEditingController bioController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Consumer(builder: (context, WidgetRef ref, child) {
      final athleteProvider = ref.watch(athleteCreateProfileProvider.notifier);
      final athleteState = ref.watch(athleteCreateProfileProvider);
      return Scaffold(
        appBar: CustomAppBar.primary(
          context,
          title: AppStrings.createProfile,
          titleColor: context.primaryContainer,
          actionStr: '3/3',
          onLeadingTap: () async {
            if (!Navigator.canPop(context)) {
              Navigator.pushReplacementNamed(
                context,
                RouteName.selectUser,
              );
            } else {
              Navigator.pop(context);
            }
            await UserAuth().clear();
          },
        ),
        body: ListView(
          padding: EdgeInsets.symmetric(horizontal: 0.055.sw, vertical: 34.h),
          children: [
            AuthTextField(
              controller: bioController,
              hint: AppStrings.bioHint,
              radius: 7.r,
              minLine: 10,
              maxLine: 10,
            ),
            32.h.verticalSpace,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppStrings.addPhotosVideos,
                  style: context.titleLarge.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Consumer(builder: (_, ref, c) {
                  final media = ref.watch(athleteCreateProfileProvider).media;

                  return Text(
                    '${media.length}/6',
                    style: context.bodySmall.copyWith(
                      color: context.primaryContainer,
                    ),
                  );
                }),
              ],
            ),
            20.h.verticalSpace,
            SizedBox(
              height: 0.3.sh,
              width: 1.sw,
              child: Consumer(builder: (_, ref, c) {
                final media = ref.watch(athleteCreateProfileProvider).media;
                final authController = ref.read(athleteCreateProfileProvider.notifier);
                return GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10, mainAxisExtent: 117),
                    itemCount: media.length >= 6 ? 6 : media.length + 1,
                    itemBuilder: (_, i) {
                      if (i == media.length) {
                        return CustomImages.addImageBox(context, () async {
                          //  ref.read(feedbackProvider.notifier).update((state) => HelperFuctions.pickImages());
                          showModalBottomSheet(
                              backgroundColor: Colors.white,
                              context: context,
                              builder: (BuildContext context) {
                                return Container(
                                  height: 180,
                                  width: 1.sw,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 10),
                                    child: Column(children: [
                                      20.verticalSpace,
                                      Container(
                                        height: 2,
                                        width: 0.2.sw,
                                        color: Colors.grey,
                                      ),
                                      30.verticalSpace,
                                      GestureDetector(
                                        onTap: () {
                                          HelperFuctions.pickImages(fromCamera: true).then((value) {
                                            if (value.isNotEmpty) {
                                              authController.addImages(files: value);
                                            }
                                          }).catchError((e) => G.Log(e));
                                          Navigator.pop(context);
                                        },
                                        child: Row(
                                          children: [
                                            10.horizontalSpace,
                                            Icon(
                                              Icons.camera,
                                              color: Colors.black,
                                              size: 29,
                                            ),
                                            10.horizontalSpace,
                                            Text(
                                              "Capture Image",
                                              style: TextStyle(color: Colors.black, fontSize: 16),
                                            ),
                                          ],
                                        ),
                                      ),
                                      20.verticalSpace,
                                      Container(
                                        height: 1,
                                        width: 0.9.sw,
                                        color: Color(0xff707070),
                                      ),
                                      20.verticalSpace,
                                      GestureDetector(
                                        onTap: () {
                                          HelperFuctions.pickImages(fromCamera: false).then((value) {
                                            if (value.isNotEmpty) {
                                              authController.addImages(files: value);
                                            }
                                          }).catchError((e) => G.Log(e));
                                          Navigator.pop(context);
                                        },
                                        child: Row(
                                          children: [
                                            10.horizontalSpace,
                                            Icon(
                                              Icons.image,
                                              color: Colors.black,
                                              size: 29,
                                            ),
                                            10.horizontalSpace,
                                            Text(
                                              "Pick Image From Gallery",
                                              style: TextStyle(color: Colors.black, fontSize: 16),
                                            ),
                                          ],
                                        ),
                                      ),
                                      20.verticalSpace,
                                    ]),
                                  ),
                                );
                              });
                        });
                      } else {
                        return CustomImages.imageBox(
                          context,
                          onDelete: () => authController.removeImage(index: i),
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
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomTextButton(
                onTap: () => Navigator.pushNamedAndRemoveUntil(context, RouteName.athleteMainHome, (route) => false),
                text: AppStrings.skip,
                bgColor: context.onPrimary,
                bdColor: context.primary,
                fixedSize: Size(181.w, 52.h),
              ),
              CustomTextButton(
                onTap: () {
                  if (bioController.text.isEmpty) {
                    Utils.warningBar(context: context, message: 'Please Write Bio');
                  } else if (athleteState.media.isEmpty) {
                    Utils.warningBar(context: context, message: 'Upload Images');
                  } else {
                    athleteProvider.uploadImagesSequentially(context).then((value) {
                      var data = {
                        'bio': bioController.text,
                      };
                      athleteProvider.uploadBio(data, context);
                    });
                  }
                  //  Navigator.pushNamedAndRemoveUntil(
                  //   context, RouteName.athleteMainHome, (route) => false);
                },
                fixedSize: Size(181.w, 52.h),
                text: AppStrings.continueStr,
              ),
            ],
          ),
        ),
      );
    });
  }
}
