import 'package:highlight/features/business/business_job_alert_fragment/provider/job_alert_fragment_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class JobAlertFragmentView extends ConsumerWidget {
  JobAlertFragmentView({super.key});

  final List<String> tabs = [
    'All Requests',
    'Accepted',
    'Wait List',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final initialIndex = ref.watch(jobAlerProvider);
    return DefaultTabController(
      length: tabs.length,
      initialIndex: initialIndex,
      animationDuration: const Duration(milliseconds: 300),
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size(1.sw, 97.h),
          child: Padding(
            padding: 35.h.topPad(),
            child: CustomTabBar.detault(
              context,
              tabs,
              
            ),
          ),
        ),
        body: TabBarView(
          children: List.generate(
            tabs.length,
            (i) => buildTabUi(
              context,
              i,
            ),
          ),
        ),
      ),
    );
  }

  Widget buildTabUi(BuildContext context, int index) {
    final statusOptions = [
      'none',
      'accepted',
      'waiting',
    ];

    return ListView.separated(
      padding: [20.h, 24.w].symetricPad(),
      itemBuilder: (_, i) => CustomCard.businessJobRequest(
        context,
        statusOptions[index],
      ),
      separatorBuilder: (_, i) => G.divider(
        context,
        h: 32.h,
      ),
      itemCount: 3,
    );
  }
}
