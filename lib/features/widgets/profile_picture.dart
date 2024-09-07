import 'dart:io';

import 'package:highlight/resources/basic_export.dart';

class ProfilePicture extends StatelessWidget {
  final double? size;
  final File? file;
  final networkImage;
  final VoidCallback? onTap;
  const ProfilePicture({super.key, this.size, this.file, this.networkImage, this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size ?? 135.h,
      child: Stack(
        children: [
          SizedBox.expand(
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: G.primaryShadow(context),
                  gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xff172671),
                        Color(0xffF6530F),
                      ])),
              child: Container(
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: context.onPrimary, width: 5)),
                child:
                 networkImage != null?
                     ClipOval(
                  child: file != null
                      ? Image.file(
                          file!,
                          fit: BoxFit.cover,
                        ):
                         Image.network(
                           networkImage,
                          fit: BoxFit.cover,
                        )
                      
                ):

                 ClipOval(
                  child: file != null
                      ? Image.file(
                          file!,
                          fit: BoxFit.cover,
                        )
                      : Image.asset(
                          AppAssets.images.user1,
                          fit: BoxFit.cover,
                        ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: G.primaryShadow(context),
              ),
              child: IconButton(
                  padding: EdgeInsets.zero,
                  style: IconButton.styleFrom(
                    fixedSize: Size.square(0.049.sh),
                    backgroundColor: context.onPrimary,
                    side: BorderSide(
                        width: 2,
                        color: context.inverseSurface.withOpacity(0.30)),
                    foregroundColor: context.onSecondary,
                  ),
                  onPressed: onTap ?? () {},
                  icon: SvgPicture.asset(AppAssets.svg.camera)),
            ),
          )
        ],
      ),
    );
  }
}
