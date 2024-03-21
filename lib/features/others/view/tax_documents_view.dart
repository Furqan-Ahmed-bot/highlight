import 'dart:io';

import 'package:highlight/resources/basic_export.dart';

class TaxDocumentView extends StatelessWidget {
  TaxDocumentView({super.key});

  final ValueNotifier<File?> file = ValueNotifier(null);

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme;
    return Scaffold(
      appBar: CustomAppBar.auth(
        context,
        title: AppStrings.taxDocuments,
      ),
      body: Container(
        margin: EdgeInsets.only(top: 30.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30.r),
            topRight: Radius.circular(30.r),
          ),
          color: colors.onPrimary,
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, -6),
              blurRadius: 25,
              color: colors.surface.withOpacity(.12),
            )
          ],
        ),
        child: ListView(
          padding: EdgeInsets.symmetric(
            horizontal: 24.w,
            vertical: 30.h,
          ),
          children: [
            AuthDropdown(
              options: AppStrings.yearOptions,
              label: AppStrings.taxYear,
              selectedOption: '2023',
              onChanged: (year) => G.Log(year),
            ),
            20.h.verticalSpace,
            ValueListenableBuilder(
                valueListenable: file,
                builder: (_, _file, c) {
                  return CustomCard.uploadFile(
                    context,
                    title: AppStrings.taxDocument,
                    file: _file,
                    onTap: () {
                      HelperFuctions.pickFile().then((pickedFile) {
                        if (pickedFile != null) {
                          file.value = pickedFile;
                        }
                      });
                    },
                    onDelete: () => file.value = null,
                  );
                }),
            119.h.verticalSpace,
            Text(
              AppStrings.faqs,
              style: textStyle.titleLarge?.copyWith(
                color: colors.tertiary,
                fontWeight: FontWeight.bold,
              ),
            ),
            30.h.verticalSpace,
            ...List.generate(
              3,
              (index) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Lorem ipsum dolor sit amet consectetur adipiscing',
                    style: textStyle.titleMedium,
                  ),
                  20.h.verticalSpace,
                ],
              ),
            ),
            30.h.verticalSpace,
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text:
                        'Tax forms are created end reported by PayPal, Inc,Learn more about ',
                    style: textStyle.titleMedium?.copyWith(
                      color: colors.surfaceVariant,
                    ),
                  ),
                  TextSpan(
                    text: 'Tax forms and reporting ',
                    style: textStyle.titleMedium,
                  ),
                  TextSpan(
                    text: 'in our Help Center.',
                    style: textStyle.titleMedium?.copyWith(
                      color: colors.surfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
