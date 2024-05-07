import 'package:highlight/resources/basic_export.dart';

class BusinessJobsView extends StatelessWidget {
  BusinessJobsView({super.key});

  final List<String> tabs = [
    'all',
    'drafts',
    'open',
    'filled',
    'closed',
  ];

  ValueNotifier<String> currentTab = ValueNotifier('applied');

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 0,
      length: tabs.length,
      animationDuration: const Duration(milliseconds: 300),
      child: Scaffold(
        appBar: CustomAppBar.primary(
          context,
          title: AppStrings.jobs,
          bottom: CustomTabBar.detault(context, tabs),
        ),
        body: TabBarView(
          children: List.generate(
            tabs.length,
            (i) => buildJobsUI(
              context,
              status: tabs[i],
            ),
          ),
        ),
      ),
    );
  }

  // Widget buildJobsUI(context, String currentTab) {
  Widget buildJobsUI(BuildContext context, {String? status}) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(
        horizontal: 24.w,
        vertical: 20.h,
      ),
      itemBuilder: (_, i) => status == 'drafts'
          ? CustomCard.draftJob(context)
          : CustomCard.businessMyJob(
              context,
              id: i.toString(),
              status: status == 'all'
                  ? tabs[HelperFuctions.getRandomInt(1, 3)]
                  : status,
            ),
      separatorBuilder: (_, i) => G.divider(
        context,
        h: 32.h,
        color: context.outline.withOpacity(0.5),
      ),
      itemCount: 2,
    );
  }
}
