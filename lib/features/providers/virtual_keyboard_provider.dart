import 'package:flutter/material.dart';

class VirtualKeyboardProvider extends ChangeNotifier {
  VirtualKeyboardData _virtualKeyboardData =
      VirtualKeyboardData(isAutoVisible: false);

  VirtualKeyboardData get virtualKeyboardData => _virtualKeyboardData;

  void setKeyboardAutoVisibility({required bool value}) {
    _virtualKeyboardData = VirtualKeyboardData(
      isAutoVisible: value,
      textEditingController: _virtualKeyboardData.textEditingController,
    );
    notifyListeners();
  }

  void hideKeyboard(
      {required bool value, required Offset hideOffset, bool force = false}) {
    if (!_virtualKeyboardData.isAutoVisible && !force) {
      return;
    }

    _virtualKeyboardData = VirtualKeyboardData(
      isAutoVisible: _virtualKeyboardData.isAutoVisible,
      textEditingController: _virtualKeyboardData.textEditingController,
      visible: value,
      offset: hideOffset,
    );
    notifyListeners();
  }

  void setTextEditingController({required TextEditingController controller}) {
    _virtualKeyboardData = VirtualKeyboardData(
      textEditingController: controller,
      isAutoVisible: _virtualKeyboardData.isAutoVisible,
      visible: _virtualKeyboardData.visible,
    );
    notifyListeners();
  }

  void setOffsetAndShow({required Offset offset}) {
    _virtualKeyboardData = VirtualKeyboardData(
      textEditingController: _virtualKeyboardData.textEditingController,
      isAutoVisible: _virtualKeyboardData.isAutoVisible,
      visible: true,
      offset: offset,
    );
    notifyListeners();
  }
}

class VirtualKeyboardData {
  final TextEditingController? textEditingController;
  final bool isAutoVisible;
  final bool visible;

  final Offset offset;

  VirtualKeyboardData({
    required this.isAutoVisible,
    this.textEditingController,
    this.visible = false,
    this.offset = Offset.zero,
  });

  bool get showKeyboard => visible;
  bool get hasController => textEditingController != null;
}
