import 'package:flutter/material.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  String _passCode = '';
  String get passCode => _passCode;
  set passCode(String value) {
    _passCode = value;
  }

  bool _unlocked = false;
  bool get unlocked => _unlocked;
  set unlocked(bool value) {
    _unlocked = value;
  }

  List<String> _passCodeList = [];
  List<String> get passCodeList => _passCodeList;
  set passCodeList(List<String> value) {
    _passCodeList = value;
  }

  void addToPassCodeList(String value) {
    passCodeList.add(value);
  }

  void removeFromPassCodeList(String value) {
    passCodeList.remove(value);
  }

  void removeAtIndexFromPassCodeList(int index) {
    passCodeList.removeAt(index);
  }

  void updatePassCodeListAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    passCodeList[index] = updateFn(_passCodeList[index]);
  }

  void insertAtIndexInPassCodeList(int index, String value) {
    passCodeList.insert(index, value);
  }

  bool _rideMode = false;
  bool get rideMode => _rideMode;
  set rideMode(bool value) {
    _rideMode = value;
  }

  bool _rideModeTop = false;
  bool get rideModeTop => _rideModeTop;
  set rideModeTop(bool value) {
    _rideModeTop = value;
  }
}
