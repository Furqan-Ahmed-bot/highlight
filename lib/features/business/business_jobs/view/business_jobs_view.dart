// ignore_for_file: must_be_immutable

import 'package:highlight/features/business/business_create_job_fragment/provider/business_job_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessJobsView extends ConsumerWidget {
  BusinessJobsView({super.key});

  final List<String> tabs = [
    'All',
    // 'Draft',
    'Open',
    'Filled',
    'Closed',
  ];

  ValueNotifier<String> currentTab = ValueNotifier('applied');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final jobsProvider = ref.watch(jobsFutureProvider);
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
        body: jobsProvider.when(
          data: (data) => TabBarView(
            children: List.generate(
              tabs.length,
              (i) => buildJobsUI(
                context,
                jobs: data[tabs[i]] ?? [],
                status: tabs[i],
              ),
            ),
          ),
          error: (error, stackTrace) => Center(
            child: Text(
              error.toString(),
            ),
          ),
          loading: () => Center(
            child: Utils.spinkitCircle(
              size: 50,
            ),
          ),
        ),
      ),

      // Scaffold(
      //   appBar: CustomAppBar.primary(
      //     context,
      //     title: AppStrings.jobs,
      //     bottom: CustomTabBar.detault(context, tabs),
      //   ),
      //   body: TabBarView(
      //     children: List.generate(
      //       tabs.length,
      //       (i) => buildJobsUI(
      //         context,
      //         status: tabs[i],
      //       ),
      //     ),
      //   ),
      // ),
    );
  }

  // Widget buildJobsUI(context, String currentTab) {
  Widget buildJobsUI(
    BuildContext context, {
    List<dynamic> jobs = const [],
    String? status,
  }) {
    return ListView.separated(
      itemCount: jobs.length,
      padding: EdgeInsets.symmetric(
        horizontal: 24.w,
        vertical: 20.h,
      ),
      itemBuilder: (_, i) => status == 'drafts'
          ? CustomCard.draftJob(context , '')
          : CustomCard.businessMyJob(context,
              id: i.toString(),
              status: status == 'all'
                  ? tabs[HelperFuctions.getRandomInt(1, 3)]
                  : status,
              data: jobs[i]),
      separatorBuilder: (_, i) => G.divider(
        context,
        h: 32.h,
        color: context.outline.withOpacity(0.5),
      ),
    );
  }
}
