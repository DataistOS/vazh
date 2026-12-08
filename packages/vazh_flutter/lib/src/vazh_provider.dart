// packages/vazh_flutter/lib/src/vazh_provider.dart
import 'package:flutter/widgets.dart';
import 'vazh_client.dart';

class VazhProvider extends InheritedWidget {
  final VazhClient client;

  const VazhProvider({super.key, required this.client, required super.child});

  static VazhClient of(BuildContext context) {
    final provider = context.dependOnInheritedWidgetOfExactType<VazhProvider>();
    assert(provider != null, 'No VazhProvider found in widget tree.');
    return provider!.client;
  }

  @override
  bool updateShouldNotify(VazhProvider oldWidget) {
    return client != oldWidget.client ||
        client.activeLocale != oldWidget.client.activeLocale;
  }
}
