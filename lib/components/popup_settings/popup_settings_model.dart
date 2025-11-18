import '/components/settings/settings_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'popup_settings_widget.dart' show PopupSettingsWidget;
import 'package:flutter/material.dart';

class PopupSettingsModel extends FlutterFlowModel<PopupSettingsWidget> {
  ///  State fields for stateful widgets in this component.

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
