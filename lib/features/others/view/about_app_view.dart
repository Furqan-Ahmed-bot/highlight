// ignore_for_file: unused_local_variable, prefer_const_constructors

import 'package:highlight/resources/basic_export.dart';
import 'package:html2md/html2md.dart' as html2md;
import 'package:flutter_markdown/flutter_markdown.dart';
import '../provider/setting_provider.dart';

class AboutAppView extends ConsumerStatefulWidget {
  const AboutAppView({super.key});

  @override
  ConsumerState<AboutAppView> createState() => _AboutAppViewState();
}

class _AboutAppViewState extends ConsumerState<AboutAppView> {
  @override
  void initState() {
    Future.microtask(() {
      ref.read(settingProvider.notifier).getDocumentation('about-app');
    });

    super.initState();
  }

  String markdown = '';
  @override
  Widget build(BuildContext context) {
    final settingState = ref.watch(settingProvider);
    final textStyle = Theme.of(context).textTheme;
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.aboutApp,
        titleColor: context.primary,
      ),
      body: Container(
        margin: EdgeInsets.only(top: 30.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30.r),
            topRight: Radius.circular(30.r),
          ),
          color: context.onPrimary,
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, -6),
              blurRadius: 25,
              color: context.surface.withOpacity(.12),
            )
          ],
        ),
        child: settingState.loading
            ? Utils.spinkit
            : ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
                itemCount: 5,
                separatorBuilder: (_, i) => 0.032.sh.verticalSpace,
                itemBuilder: (_, i) {
                  markdown = settingState.loading ? html2md.convert('') : html2md.convert(settingState.settingsData['content']);
                  return

                      //  Text(
                      //   AppStrings.dummyContent,
                      //   style: textStyle.titleMedium?.copyWith(
                      //     color: context.surfaceVariant,
                      //   ),
                      // );

                      MarkdownBody(
                    data: markdown,
                    styleSheet: MarkdownStyleSheet(
                        h1: TextStyle(
                          fontSize: 27.sp,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff444444),
                        ),
                        p: TextStyle(
                          fontSize: 17.sp,
                        ),
                        listBullet: TextStyle(
                          fontSize: 25,
                        )),
                  );
                }),
      ),
    );
  }
}
