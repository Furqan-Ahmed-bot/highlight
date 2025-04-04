import 'package:highlight/resources/basic_export.dart';

import '../../business_home_fragment/provder/business_home_provider.dart';

class BusinessStartNewChatView extends ConsumerStatefulWidget {
  const BusinessStartNewChatView({super.key});

  @override
  ConsumerState<BusinessStartNewChatView> createState() => _BusinessStartNewChatViewState();
}

class _BusinessStartNewChatViewState extends ConsumerState<BusinessStartNewChatView> {
  @override
  void initState() {
    Future.microtask(() {
      ref.read(businessHomeProvider.notifier).getAllAthleteData(true);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final getAllAthletes = ref.watch(businessHomeProvider);

    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.startNewChat,
        titleColor: context.primary,
      ),
      body: getAllAthletes.loading
          ? Utils.spinkit
          : ListView.separated(
              padding: EdgeInsets.symmetric(
                horizontal: 0.055.sw,
                vertical: 30.h,
              ),
              itemCount: getAllAthletes.allAthelete.length,
              separatorBuilder: (_, i) => Divider(
                color: const Color(0xff9BA8BB),
                height: 20.h,
              ),
              itemBuilder: (_, i) => contactTile(context, getAllAthletes.allAthelete[i]),
            ),
    );
  }

  Widget contactTile(BuildContext context, data) {
    return InkWell(
      onTap: () => Navigator.popAndPushNamed(
        context,
        RouteName.businessSingleChat,
        arguments: MyArguments(data: data['id'], otherData: data['fullName']),
      ),
      child: Row(
        children: [
          SizedBox(
            height: 40,
            width: 40,
            child: ClipOval(
              child: Image.network(
                data['profilePicture'],
                fit: BoxFit.fill,
              ),
            ),
          ),
          16.w.horizontalSpace,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${data['fullName']}',
                style: context.titleLarge.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              7.h.verticalSpace,
              Text(
                '${data['email']}',
                style: context.bodySmall.copyWith(
                  color: context.outline,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
