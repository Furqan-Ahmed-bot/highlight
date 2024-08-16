// ignore_for_file: library_private_types_in_public_api, prefer_const_constructors

import 'package:highlight/features/athlete/athlete_wallet/provider/athlete_wallet_provider.dart';
import 'package:highlight/model/athlete_bank_model.dart';
import 'package:highlight/resources/basic_export.dart';


class AthleteSelectBankView extends ConsumerStatefulWidget {
  const AthleteSelectBankView({super.key});

  @override
  ConsumerState<AthleteSelectBankView> createState() => _AthleteSelectBankViewState();
}

class _AthleteSelectBankViewState extends ConsumerState<AthleteSelectBankView> {

    late List<BankModel> banks;
  late BankModel? selectedBank;
  late AthleteWalletProvider walletController;

   @override
  void initState() {
    Future.microtask((){
          ref.read(athleteWalletPovider.notifier).getAllBanks();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final walletProvider = ref.read(athleteWalletPovider);
    final walletCntrl = ref.watch(athleteWalletPovider);
    final walletController = ref.read(athleteWalletPovider.notifier);
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.selectBank,
      ),
      body:
            walletCntrl.loading?
        Utils.spinkit :
       ListView(
        padding: EdgeInsets.symmetric(
          horizontal: 0.055.sw,
          vertical: 30.h,
        ),
        children: [
   
                 Column(
            children: [
                 ...List.generate(
            walletCntrl.allBanks.length,
            (i) => bankDetailTile(
              context,
              // bank: banks[i],
              isSelected: walletCntrl.allBanks[i]['id'] == walletProvider.bankId,
              bankData: walletCntrl.allBanks[i],
              onTap: (){
                 walletController.setSelectedBank(walletCntrl.allBanks[i]['bank_name'] , walletCntrl.allBanks[i]['id']);
              }
            ),
          ),
            ],
          ),
      //   future.when(data: (data)=>
      //        Column(
      //       children: [
      //            ...List.generate(
      //       data.length,
      //       (i) => bankDetailTile(
      //         context,
      //         // bank: banks[i],
      //         isSelected: data[i]['id'] == walletProvider.bankId,
      //         bankData: data[i],
      //         onTap: (){
      //            walletController.setSelectedBank(data[i]['bank_name'] , data[i]['id']);
      //         }
      //       ),
      //     ),
      //       ],
      //     )
      //   ,error: (error, stackTrace) => G.errorWidget(context),
      // loading: () => G.loadingWidget(context),
        
      //   ),

          4.h.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(
                AppAssets.svg.addIconBlue,
              ),
              7.w.horizontalSpace,
              InkWell(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    RouteName.athleteAddBank,
                  );
                },
                child: Text(
                  AppStrings.addNow,
                  style: context.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                    decoration: TextDecoration.underline,
                    decorationColor: context.primary,
                  ),
                ),
              ),
            ],
          )
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          left: 0.055.sw,
          right: 0.055.sw,
          bottom: 0.035.sh,
          top: 0.016.sh,
        ),
        child: CustomTextButton(
          onTap: () {


             if(walletCntrl.bankName.isEmpty){
                 Utils.warningBar(context: context, message: "Please Select Bank");
             }
             else{
                walletProvider.withdrawAmountController.clear();
            Navigator.pushNamed(
              context,
              RouteName.athleteWithdraw,
            );
               
             }

          
          },
          bgColor: context.primary,
          text: AppStrings.confirm,
        ),
      ),
    );
  }


    Widget bankDetailTile(
    BuildContext context, {
    // required BankModel bank,
    VoidCallback? onTap,
     bool isSelected = false,
    final bankData
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: G.tileDecoration1(context),
        margin: EdgeInsets.only(
          bottom: 16.h,
        ),
        padding: EdgeInsets.symmetric(
          vertical: 11.h,
          horizontal: 20.w,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
  
             SvgPicture.asset(
                        AppAssets.svg.bankBlue,
                      ),
                16.w.horizontalSpace,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      // bank.name,
                      '${bankData['bank_name']}',
                      style: context.titleMedium,
                    ),
                    Text(
                       '${bankData['routing_number']}',
                      style: context.titleSmall,
                    ),
                  ],
                ),
              ],
            ),
            CustomRadionButton(value: isSelected),
          ],
        ),
      ),
    );
  }
}
