import 'dart:developer';

import 'package:highlight/resources/basic_export.dart';

class G {
  static Log(v) => log(v.toString());

  static Widget divider(context, {double? h, Color? color, double? thickness}) {
    return Divider(
      color: color ?? Theme.of(context).colorScheme.onBackground,
      height: h ?? 40.h,
      thickness: thickness ?? 1,
    );
  }

  static Widget logoImageBox() => Center(
        child: CustomImages.logo(
          h: 0.096.sh,
          w: 0.360.sw,
        ),
      );

  static List<BoxShadow> primaryShadow(context) => [
        BoxShadow(
          blurRadius: 20,
          offset: const Offset(0, 4),
          color: Theme.of(context).colorScheme.surface.withOpacity(
                0.10,
              ),
        ),
      ];

  static Widget errorWidget(context, {String? error}) {
    return Center(
      child: Text(error ?? AppStrings.somethingWentWrong),
    );
  }

  static Widget loadingWidget(context, {double? size}) {
    return Center(
      child: SizedBox.square(
        dimension: size ?? 50.h,
        child: CircularProgressIndicator(
          color: Theme.of(context).colorScheme.secondary,
        ),
      ),
    );
  }

  static BoxDecoration cardDecoration1(colors) => BoxDecoration(
        color: colors.onPrimary,
        borderRadius: BorderRadius.circular(15.r),
        border: Border.all(
          color: colors.primary.withOpacity(0.1),
        ),
        boxShadow: [
          BoxShadow(
              color: colors.tertiary.withOpacity(0.06),
              offset: const Offset(0, 3),
              blurRadius: 16)
        ],
      );
  static BoxDecoration tileDecoration1(colors,{Color? bgColor}) => BoxDecoration(
        color: bgColor ?? colors.onPrimary,
        borderRadius: BorderRadius.circular(7.r),
        border: Border.all(
          color: colors.onInverseSurface.withOpacity(0.1),
        ),
        boxShadow: [
          BoxShadow(
            color: colors.surface.withOpacity(0.1),
            offset: const Offset(0, 4),
            blurRadius: 20,
          ),
        ],
      );

  static Map<String, dynamic> demoJob(
          {String? id = '0', String? status = 'not-applied'}) =>
      {
        'id': id,
        'name': 'Business ABC',
        'timeStamp': 'yesterday',
        'image': '',
        'imageCaption':
            'The standard chunk of Lorem Ipsum used since the 1500s is reproduced below for those interested. Sections 1.10.32 and 1.10.33 from "de Finibus Bonorum et Malorum" by Cicero are also reproduced in their exact original form,',
        'description':
            'The standard chunk of Lorem Ipsum used since the 1500s is reproduced below for those interested. Sections 1.10.32 and 1.10.33 from "de Finibus Bonorum et Malorum" by Cicero are also reproduced in their exact original form,The standard chunk of Lorem Ipsum used since the 1500s is reproduced below for those interested. Sections 1.10.32 and 1.10.33 from "de Finibus Bonorum et Malorum" by Cicero are also reproduced in their exact original form.',
        'status': status,
        'tags': [
          'tag 1',
          'tag 2',
          'tag 3',
        ],
        'requirements': [
          'The standard chunk of Lorem Ipsum used since the 1500s is reproduced below for those interested. Sections',
          'The standard chunk of Lorem Ipsum used since the 1500s is reproduced below for those interested. Sections',
          'The standard chunk of Lorem Ipsum used since the 1500s is reproduced below for those interested. Sections',
        ],
        'date': '20 years old',
        'time': '12:00 PM',
        'zoom_meeting_link':
            'The standard chunk of Lorem Ipsum used since the 1500s is below for those interested. Section',
      };
}
