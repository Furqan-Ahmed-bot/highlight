import 'dart:io';
import 'package:highlight/features/auth/provider/auth_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class CreateProfileAttachementView extends StatelessWidget {
  CreateProfileAttachementView({super.key});
  final TextEditingController bioController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final textStyles = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: CustomAppBar.auth(context,
          title: AppStrings.createProfile,
          
          titleColor:  Theme.of(context).colorScheme.primaryContainer,
           actionStr: '3/3'),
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
                style: textStyles.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Consumer(builder: (_, ref, c) {
                final media = ref.watch(authProviderNotifier).media;

                return Text(
                  '${media.length}/6',
                  style: textStyles.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.primaryContainer,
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
              final media = ref.watch(authProviderNotifier).media;
              final authController = ref.read(authProviderNotifier.notifier);
              return GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      mainAxisExtent: 117),
                  itemCount: media.length >= 6 ? 6 : media.length + 1,
                  itemBuilder: (_, i) {
                    if (i == media.length) {
                      return addImageBox(context, () async {
                        //  ref.read(feedbackProvider.notifier).update((state) => HelperFuctions.pickImages());

                        HelperFuctions.pickImages().then((value) {
                          if (value.isNotEmpty) {
                            authController.addImages(files: value);
                          }
                        }).catchError((e) => G.Log(e));
                      });
                    } else {
                      return imageBox(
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
              onTap: () => Navigator.pushNamedAndRemoveUntil(
                  context, RouteName.mainHome, (route) => false),
              text: AppStrings.skip,
              bgColor: colors.onPrimary,
              bdColor: colors.primary,
              fixedSize: Size(181.w, 52.h),
            ),
            CustomTextButton(
              onTap: () =>Navigator.pushNamedAndRemoveUntil(
                  context, RouteName.mainHome, (route) => false),
              fixedSize: Size(181.w, 52.h),
              text: AppStrings.continueStr,
            ),
          ],
        ),
      ),
    );
  }

  Widget addImageBox(context, onTap) {
    final colors = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      child: Container(
        height: 117.h,
        width: 117.w,
        decoration: BoxDecoration(
            color: colors.onPrimary, borderRadius: BorderRadius.circular(7.r)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(7.r),
          child: DottedBorder(
            radius: Radius.circular(7.r),
            color: colors.outline,
            dashPattern: const [7, 7],
            child: SizedBox(
              height: 117.h,
              width: 117.w,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add_circle,
                    color: colors.outline,
                    size: 30,
                  ),
                  10.h.verticalSpace,
                  Text(
                    AppStrings.addMore,
                    style: textStyle.bodySmall?.copyWith(
                      color: colors.outline,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget imageBox(context, {File? image, VoidCallback? onDelete}) {
    final colors = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme;

    return SizedBox(
      height: 127.h,
      width: 127.w,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            bottom: 0,
            child: Container(
              height: 117.h,
              width: 117.w,
              decoration: BoxDecoration(
                color: colors.primary,
                borderRadius: BorderRadius.circular(7.r),
                image: image != null
                    ? DecorationImage(
                        image: FileImage(image),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
            ),
          ),
          Positioned(
            right: 0,
            top: 0,
            child: SizedBox.square(
              dimension: 24.h,
              child: IconButton(
                onPressed: onDelete ?? () {},
                style: IconButton.styleFrom(
                  padding: EdgeInsets.zero,
                  iconSize: 15,
                  shape: OvalBorder(
                      side: BorderSide(color: colors.onSecondary, width: 2)),
                  backgroundColor: colors.error,
                  fixedSize: const Size.square(25),
                ),
                icon: Icon(
                  Icons.close,
                  color: colors.onSecondary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
