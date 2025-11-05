import 'package:flutter/material.dart';

abstract class Utils {
  static snackBar(
    BuildContext context,
    String msg, {
    bool isError = false,
    Color? color,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor:
            color ?? (isError ? Colors.redAccent : Color(0xFF896C6C)),
        content: Text(
          msg,
          style: TextStyle(color: Colors.white, fontFamily: 'Roboto'),
        ),
      ),
    );
  }
}
