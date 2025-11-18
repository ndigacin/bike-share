import '/components/battery_white/battery_white_widget.dart';
import '/components/ride_bottom/ride_bottom_widget.dart';
import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'home_page_widget.dart' show HomePageWidget;
import 'package:flutter/material.dart';

class HomePageModel extends FlutterFlowModel<HomePageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for batteryWhite component.
  late BatteryWhiteModel batteryWhiteModel;
  // State field(s) for GoogleMapLight widget.
  LatLng? googleMapLightsCenter;
  final googleMapLightsController = Completer<GoogleMapController>();
  // State field(s) for GoogleMapDark widget.
  LatLng? googleMapDarksCenter;
  final googleMapDarksController = Completer<GoogleMapController>();
  // Model for rideBottom component.
  late RideBottomModel rideBottomModel;

  @override
  void initState(BuildContext context) {
    batteryWhiteModel = createModel(context, () => BatteryWhiteModel());
    rideBottomModel = createModel(context, () => RideBottomModel());
  }

  @override
  void dispose() {
    batteryWhiteModel.dispose();
    rideBottomModel.dispose();
  }
}
