import 'package:flutter/material.dart';

class Loading {
  Loading._();

  static final Loading _instance = Loading._();

  factory Loading() => _instance;

  bool _isShowing = false;

  void show({required BuildContext context, String text = 'Loading...'}) {
    if (_isShowing) {
      return;
    }

    _isShowing = true;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return PopScope(
          child: Dialog(
            backgroundColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 40,
                  children: [
                    const CircularProgressIndicator(
                      color: Colors.white,
                      strokeCap: StrokeCap.round,
                      strokeWidth: 12,
                      strokeAlign: 8,
                    ),
                    SizedBox(),
                    Text(text, style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    ).then((_) {
      _isShowing = false;
    });
  }

  void hide({required BuildContext context}) {
    if (_isShowing) {
      // If a dialog is showing, pop it.
      Navigator.of(context, rootNavigator: true).pop();
    }
  }
}
