import 'package:flutter/material.dart';

ValueNotifier<int> indexPageNotifier = ValueNotifier(0);
ValueNotifier<bool> themeModeNotifier = ValueNotifier(false);
ValueNotifier<bool?> checkNotifierWithTriste = ValueNotifier(false);
ValueNotifier<bool> checkNotifierWithNoTriste = ValueNotifier(true);
ValueNotifier<bool> switchNotifier = ValueNotifier(false);
ValueNotifier<double> sliderNotifier = ValueNotifier<double>(0.0);
ValueNotifier<String> dropDownNotifier = ValueNotifier<String>("1");

ValueNotifier<String> textFieldNotifier = ValueNotifier("");
