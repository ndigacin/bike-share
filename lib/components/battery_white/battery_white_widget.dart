import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/random_data_util.dart' as random_data;
import 'package:flutter/material.dart';
import 'battery_white_model.dart';
export 'battery_white_model.dart';

class BatteryWhiteWidget extends StatefulWidget {
  const BatteryWhiteWidget({
    super.key,
    this.chargingPercentage,
  });

  final double? chargingPercentage;

  @override
  State<BatteryWhiteWidget> createState() => _BatteryWhiteWidgetState();
}

class _BatteryWhiteWidgetState extends State<BatteryWhiteWidget> {
  late BatteryWhiteModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BatteryWhiteModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        final items = List.generate(random_data.randomInteger(10, 10),
            (index) => random_data.randomInteger(0, 10)).toList();

        return Row(
          mainAxisSize: MainAxisSize.max,
          children: List.generate(items.length, (itemsIndex) {
            final itemsItem = items[itemsIndex];
            return Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 4.0, 0.0),
              child: Container(
                width: 4.0,
                height: 12.0,
                decoration: BoxDecoration(
                  color: functions.batteryPercentage(
                          widget.chargingPercentage, 10, itemsIndex)
                      ? FlutterFlowTheme.of(context).primaryText
                      : FlutterFlowTheme.of(context).secondaryText,
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
