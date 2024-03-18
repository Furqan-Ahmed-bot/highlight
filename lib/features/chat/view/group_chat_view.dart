 import 'package:highlight/resources/basic_export.dart';

class GroupChatView extends StatelessWidget {
  const GroupChatView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;
    return Scaffold(
      appBar: CustomAppBar.auth(
        context,
        title: 'Business ABC Job Group',
        titleColor: colors.primary,  
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: 0.055.sw,
          vertical: 0.032.sh,
        ),
      ),
    );
  }
}
