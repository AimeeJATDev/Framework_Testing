import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:rolodex/screens/contact_groups.dart';

import 'contacts.dart';


const double largeScreenMinWidth = 600.0;

class AdaptiveLayout extends StatefulWidget {
  const AdaptiveLayout({super.key});
  
  @override
  State<AdaptiveLayout> createState() => _AdaptiveLayoutState();
}

class _AdaptiveLayoutState extends State<AdaptiveLayout> {
  int selectedListId = 0;

  void _onContactListSelected(int listId) {
    setState(() {
      selectedListId = listId;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
        builder: (context, constraints) {
            final isLargeScreen = constraints.maxWidth > largeScreenMinWidth;

            if (isLargeScreen) {
                return _buildLargeScreenLayout();
            } else {
                return const ContactGroupsPage();        
            }  
        },
    );
  }

  Widget _buildLargeScreenLayout() {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.extraLightBackgroundGray,
      child: SafeArea(
        child: Row(
          children: [
            const SizedBox(width: 320, child: Text('Sidebar Placeholder')),
            Container(width: 1, color: CupertinoColors.separator),
            const Expanded(child: Text('Detail Placeholder')),
          ],
        ),
      ),
    );
  }
}