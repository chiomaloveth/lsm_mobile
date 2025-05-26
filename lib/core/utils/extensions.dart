import 'package:flutter/material.dart';

extension ThemeExtensions on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  Size get size => MediaQuery.of(this).size;
  double get deviceHeight => size.height;
  double get deviceWidth => size.width;
  double scaledDeviceHeight(double h) => size.height * h;
  double scaledDeviceWidth(double w) => size.width * w;
}

extension WidgetOnTapExtension on Widget {
  InkWell onTap({required void Function()? onTap}) {
    return InkWell(onTap: onTap, child: this);
  }
}

extension PaddingExtension on Widget {
  Widget pad([double value = 8.0]) {
    return Padding(padding: EdgeInsets.all(value), child: this);
  }

  Widget padSymmetric({double horizontal = 0.0, double vertical = 0.0}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontal, vertical: vertical),
      child: this,
    );
  }

  Widget padOnly({
    double left = 0.0,
    double top = 0.0,
    double right = 0.0,
    double bottom = 0.0,
  }) {
    return Padding(
      padding: EdgeInsets.only(
        left: left,
        top: top,
        right: right,
        bottom: bottom,
      ),
      child: this,
    );
  }
}
