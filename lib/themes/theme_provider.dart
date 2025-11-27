 import 'package:chat_application/themes/dark_mode.dart';
import 'package:chat_application/themes/light_mode.dart';
import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier{
  ThemeData _themeData=lightmode;
  ThemeData get themedata => _themeData;
  bool get isDarkMode => _themeData == darkMode;
set themedata(ThemeData themedata){
  _themeData = themedata;
  notifyListeners();
}
void toggleTheme(){
  if(_themeData == lightmode){  
    themedata = darkMode;
  }else{
    themedata = lightmode;
  }
}
}