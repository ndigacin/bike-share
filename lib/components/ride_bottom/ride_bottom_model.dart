import '/components/settings/settings_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'ride_bottom_widget.dart' show RideBottomWidget;
import 'package:flutter/material.dart';

class RideBottomModel extends FlutterFlowModel<RideBottomWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // Model for settings component.
  late SettingsModel settingsModel;

  @override
  void initState(BuildContext context) {
    settingsModel = createModel(context, () => SettingsModel());
  }

  @override
  void dispose() {
    settingsModel.dispose();
  }
}
