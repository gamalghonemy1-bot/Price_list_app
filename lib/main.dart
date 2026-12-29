import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'package:archive/archive.dart';
import 'package:xml/xml.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:file_picker/file_picker.dart';
import 'package:speech_to_text/speech_to_text.dart';

part 'helpers.dart';
part 'ui.dart';
part 'voice.dart';
part 'price_list.dart';

late SharedPreferences prefs;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  prefs = await SharedPreferences.getInstance();
  runApp(MaterialApp(
    title: 'قايمة الأسعار',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: kPaper,
      colorScheme: ColorScheme.fromSeed(seedColor: kYel, brightness: Brightness.dark).copyWith(surface: kCard, onSurface: kInk, primary: kYel, onPrimary: kOnAccent),
    ),
    builder: (c, w) => Directionality(textDirection: TextDirection.rtl, child: w!),
    home: const PriceListScr(),
  ));
}
