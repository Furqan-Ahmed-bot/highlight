import 'package:highlight/features/athlete/athlete_wallet/provider/athlete_wallet_provider.dart';
import 'package:highlight/resources/basic_export.dart';

// ignore: must_be_immutable
class AthleteAddBankView extends ConsumerWidget {
  AthleteAddBankView({super.key});

  final List<String> bankNames = [
    'Wells Frago',
    'Chase Bank',
    'Bank of America',
  ];

  ValueNotifier<String?> selectedBank = ValueNotifier(null);
  final TextEditingController accNumController = TextEditingController();
  final TextEditingController routingNumController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final walletController = ref.read(athleteWalletPovider.notifier);
      final walletControllerState = ref.watch(athleteWalletPovider);

    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.addBank,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: 0.055.sw,
          vertical: 30.h,
        ),
        children: [
          // ValueListenableBuilder(
          //   valueListenable: selectedBank,
          //   builder: (_, v, c) {
          //     return AuthDropdown(
          //       label: AppStrings.selectBank,
          //       options: bankNames,
          //       selectedOption: v,
          //       onChanged: (val) => selectedBank.value = val ?? '',
          //     );
          //   },
          // ),
          // 16.h.verticalSpace,
          AuthTextField(
            label: AppStrings.accountNumber,
            hint: '112232439812352',
            controller: accNumController,
          ),
          16.h.verticalSpace,
          AuthTextField(
            label: AppStrings.routingNumber,
            hint: '1122324398',
            controller: routingNumController,
          ),
          40.h.verticalSpace,
          CustomTextButton(
            onTap: () {

               if(accNumController.text.isEmpty){
                  Utils.warningBar(context: context, message: 'Please Enter Account Number');
               }
               else if(routingNumController.text.isEmpty){
                 Utils.warningBar(context: context, message: 'Please Enter Routing Number');
                  
                 
               }
               else{
                   var data = {
                 "accountNumber" : accNumController.text,
                 "routingNumber" : routingNumController.text
              };

                 walletController.AddBank(context, data);
                 
               }

           
             
           

              // walletController.addBank(
              //   name: selectedBank.value ?? '',
              //   accountNumber: accNumController.text.trim(),
              // );

              // Navigator.pop(context);
            },
            loader: walletControllerState.loading ? true : false,
            text: AppStrings.addNow,
            shadowColor: const Color(0x59060606),
          ),
        ],
      ),
    );
  }
}
