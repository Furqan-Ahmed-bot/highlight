import 'package:highlight/features/business/payment/provider/payment_method_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessAddCardView extends StatelessWidget {
  BusinessAddCardView({super.key});
  final TextEditingController holderName = TextEditingController();
  final TextEditingController cardNum = TextEditingController();
  final TextEditingController exp = TextEditingController();
  final TextEditingController cvc = TextEditingController();
  DateTime expDate = DateTime.now();

  final List<String> options = [
    AppAssets.svg.masterCardLarge,
    AppAssets.svg.payPalLarge,
    AppAssets.svg.applePayLarge,
  ];

  ValueNotifier<int> selectedOption = ValueNotifier(0);

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.addCard,
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: EdgeInsets.symmetric(
            horizontal: 0.055.sw,
            vertical: 30.h,
          ),
          children: [
            Text(
              AppStrings.selectCard,
              style: context.labelLarge,
            ),
            17.h.verticalSpace,
            ValueListenableBuilder(
              valueListenable: selectedOption,
              builder: (_, selectedIndex, c) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(
                    options.length,
                    (i) => InkWell(
                      onTap: () => selectedOption.value = i,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        height: 107.h,
                        width: 120.w,
                        decoration: G.tileDecoration1(
                          context,
                          bgColor: selectedIndex == i
                              ? context.primary.withOpacity(0.8)
                              : context.onPrimary,
                        ),
                        child: Center(
                          child: SvgPicture.asset(options[i]),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            30.h.verticalSpace,
            CardTextField(
              label: AppStrings.cardHolder,
              hint: AppStrings.cardNumHint,
              controller: holderName,
              validation: (value) {
                if (value == null || value.isEmpty) {
                  return AppStrings.enterHolderName;
                }
                return null;
              },
            ),
            16.h.verticalSpace,
            CardTextField(
              label: AppStrings.cardNum,
              hint: AppStrings.cardNumHint,
              controller: cardNum,
              type: TextInputType.number,
              maxLength: 16,
              validation: (value) {
                if (value == null || value.isEmpty) {
                  return AppStrings.enterCardNumber;
                }
                if (!HelperFuctions.isValidCardNumber(value)) {
                  return AppStrings.enterValidCardNumber;
                }
                return null;
              },
            ),
            16.h.verticalSpace,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: 188.w,
                  child: CardTextField(
                    label: AppStrings.expDate,
                    hint: AppStrings.cardNumHint,
                    controller: exp,
                    readOnly: true,
                    onTap: () async {
                      await HelperFuctions.selectDate(context,
                              startYear: DateTime.now().year,
                              initialYear: DateTime.now().year + 5)
                          .then((value) {
                        if (value != null) {
                          G.Log(value);
                          // controller.setDob(value);
                          expDate = value;
                          exp.text =
                              HelperFuctions.getFormattedExpiryDate(value);
                          G.Log('selected Expiry date  $expDate');
                        }
                      });
                    },
                    validation: (p0) {
                      if (p0 == null || p0.isEmpty) {
                        return AppStrings.enterExpiry;
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(
                  width: 188.w,
                  child: CardTextField(
                    label: AppStrings.cvc,
                    hint: AppStrings.cardNumHint,
                    controller: cvc,
                    maxLength: 3,
                    type: TextInputType.number,
                    validation: (value) {
                      if (value == null || value.isEmpty) {
                        return AppStrings.enterCvc;
                      }
                      if (!HelperFuctions.isValidCvc(value)) {
                        return AppStrings.enterValidCvc;
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          left: 0.055.sw,
          right: 0.055.sw,
          bottom: 0.035.sh,
          top: 0.016.sh,
        ),
        child: Consumer(builder: (_, ref, c) {
          return CustomTextButton(
            onTap: () {
              if (formKey.currentState != null &&
                  formKey.currentState!.validate()) {
                ref.read(businessPaymentMethodProvider.notifier).addCardMethod(
                      context,
                      holderName: holderName.text.trim(),
                      expiry: expDate,
                      cardNum: cardNum.text.trim(),
                      cvc: cvc.text.trim(),
                    );
              }
            },
            bgColor: context.primary,
            text: AppStrings.addNow,
          );
        }),
      ),
    );
  }
}
