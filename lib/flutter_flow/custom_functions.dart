import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';

bool batteryPercentage(
  double? chargePercentage,
  int? items,
  int? currentIndex,
) {
  // Add your function code here!
  int calc = int.parse(
      (double.parse((chargePercentage! / items!).toStringAsFixed(1)))
          .toStringAsFixed(0));

  if (calc >= (currentIndex! + 1)) {
    return true;
  } else {
    return false;
  }
}

int stringLength(String? string) {
  // Add your function code here!
  return (string ?? "").length;
}

String combineString(List<String>? base) {
  // combine all strings together
  String value = '';
  try {
    if (base != null) {
      value = base.join('');
    }
  } catch (e) {
    print('Error in combineString ${e.toString()}; ${base?.join(',')}');
  }
  return value;
}

String removeFromString(
  String? str,
  int? toRemove,
) {
  // Add your function code here!
  if (str != null) {
    str = str.substring(0, str.length - (toRemove ?? 0));
    return str;
  } else {
    return str ?? "";
  }
}

List<String> removeLast(List<String>? list) {
  // Add your function code here!
  list!.removeLast();
  return list;
}
