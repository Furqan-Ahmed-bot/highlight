import '../../resources/basic_export.dart';

final sliderProvider = StateProvider.autoDispose<int>(
  (ref) {
    return 0;
  },
);

class CustomSlider extends ConsumerWidget {
  const CustomSlider({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              color: colors.onPrimaryContainer.withOpacity(0.33),
            ),
            padding: EdgeInsets.symmetric(
              vertical: 0.018.sh,
              horizontal: 0.046.sw,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.distance,
                  style: textStyles.titleMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                // 0.014.sh.verticalSpace,
                Consumer(
                  builder: (_, ref, c) {
                    final state = ref.watch(sliderProvider);
                    final stateController = ref.read(sliderProvider.notifier);
                    return  Container(
                      height: 13,
                      child: Row(
                        children: [
                          Draggable(
                            affinity: Axis.horizontal,
                            axis:  Axis.horizontal,
                            childWhenDragging: CircleAvatar(
                              radius: 7,
                              backgroundColor: colors.onSecondary,
                            ) ,
                            onDragEnd: (details) => G.Log(details),
                            feedback: const SizedBox.shrink(),
                            child: CircleAvatar(
                              radius: 7,
                              backgroundColor: colors.onSecondary,
                            ),
                          ),
                          Container(
                            height: 7,
                            color: colors.secondary,
                            width: 100,
                          ),
                          CircleAvatar(
                            radius: 7,
                            backgroundColor: colors.onSecondary,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
