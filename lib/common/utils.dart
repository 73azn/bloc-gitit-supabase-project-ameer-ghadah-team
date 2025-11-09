import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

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
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  static String dateFormater(String date) {
    DateFormat parser = DateFormat("yyyy-MM-dd'T'HH:mm:ss");
    date = DateFormat('MMM d h:mm a').format(parser.parse(date));
    return date;
  }
}
