import 'package:highlight/resources/basic_export.dart';

class TermAndConditionsView extends StatelessWidget {
  const TermAndConditionsView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme;
    return Scaffold(
      appBar: CustomAppBar.auth(
        context,
        title: AppStrings.termsAndC,
        titleColor: colors.primary,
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
      
      child: ListView.separated(
        padding: EdgeInsets.symmetric(
          horizontal: 24.w, vertical: 20.h),
        itemCount: 5,
        separatorBuilder: (_, i) => 0.032.sh.verticalSpace,
        itemBuilder: (_, i) => Text(
          AppStrings.dummyContent,
          style: textStyle.titleMedium?.copyWith(
            color: colors.surfaceVariant,
          ),
        ),
      ),

      ),

    
    );
  }
}
