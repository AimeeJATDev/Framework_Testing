import 'package:cupertino_ui/cupertino_ui.dart';

import 'contact_groups.dart';

const double largeScreenMinWidth = 600.0;

class AdaptiveLayout extends StatefulWidget {
  const AdaptiveLayout({super.key});
  
  @override
  State<AdaptiveLayout> createState() => _AdaptiveLayoutState();
}

class _AdaptiveLayoutState extends State<AdaptiveLayout> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
        builder: (context, constraints) {
            final isLargeScreen = constraints.maxWidth > largeScreenMinWidth;

            if (isLargeScreen) {
                return const Text('Large screen layout');
            } else {
                return const ContactGroupsPage();
            }
        }
    );
  }
}