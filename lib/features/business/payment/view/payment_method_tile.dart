import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:highlight/features/business/payment/provider/payment_method_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class PaymentMethodTile extends ConsumerStatefulWidget {
  final int i;
  final bool isSildable;
  const PaymentMethodTile({
    super.key,
    required this.i,
    this.isSildable = false,
  });

  @override
  ConsumerState<PaymentMethodTile> createState() => _PaymentMethodTileState();
}

class _PaymentMethodTileState extends ConsumerState<PaymentMethodTile>
    with SingleTickerProviderStateMixin {
  late SlidableController slidableController;

  @override
  void initState() {
    super.initState();
    slidableController = SlidableController(this);
  }

  @override
  Widget build(BuildContext context) {
    final paymentMethods =
        ref.watch(businessPaymentMethodProvider).paymentMethods;
    final selectedMethod =
        ref.watch(businessPaymentMethodProvider).selectedPaymentMethod;
    final controller = ref.read(businessPaymentMethodProvider.notifier);

    return Slidable(
      enabled: widget.isSildable,
      closeOnScroll: true,
      controller: slidableController,
      endActionPane: ActionPane(
        motion: const BehindMotion(),
        extentRatio: .2,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 30.w),
            child: InkWell(
              onTap: () {
                CustomDialog.delete(
                  context,
                  subTitle: 'Are you sure you want to delete\nthis card? ',
                  onDelete: () {
                    controller.removeMethod(context, paymentMethods[widget.i]);
                    slidableController.close();
                  },
                );
              },
              child: SvgPicture.asset(
                AppAssets.svg.binRed,
              ),
            ),
          )
        ],
      ),
      child: InkWell(
        onTap: () => controller.selectMethod(paymentMethods[widget.i]),
        child: Container(
          decoration: G.tileDecoration1(context),
          padding: EdgeInsets.symmetric(
            vertical: 20.h,
            horizontal: 20.w,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  paymentMethods[widget.i].img.isNotEmpty
                      ? SvgPicture.asset(
                          paymentMethods[widget.i].img,
                        )
                      : SvgPicture.asset(
                          AppAssets.svg.bankBlue,
                        ),
                  16.w.horizontalSpace,
                  Text(
                    paymentMethods[widget.i].paymentTitle,
                    style: context.titleMedium,
                  ),
                ],
              ),
              CustomRadionButton(
                  value: paymentMethods[widget.i] == selectedMethod),
            ],
          ),
        ),
      ),
    );
  }
}
