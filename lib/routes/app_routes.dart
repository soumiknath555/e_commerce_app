import 'package:ecomarce_app/ui/dashboard/cart_page.dart';
import 'package:ecomarce_app/ui/dashboard/dashboard_page.dart';
import 'package:flutter/cupertino.dart';


import '../ui/dashboard/home_page.dart';
import '../ui/dashboard/setting_page.dart';
import '../ui/dashboard/which_list.dart';
import '../ui/login/login_page.dart';
import '../ui/sing_up/register_page.dart';
import '../ui/splash/splash_page.dart';

class AppRoutes {

  static const HOME_PAGE = "/home_page";
  static const DASHBOARD_PAGE  = "/dashboard_page";
  static const CART_PAGE = "cart_page";
  static const SETTING_PAGE = "/setting_page";
  static const WHICH_LIST = "/which_list";
  static const LOGIN_PAGE = "/login_page";
  static const REGISTER_PAGE = "/register_page";
  static const SPLASH_PAGE = "/splash_page";

  static Map<String , Widget Function(BuildContext)> routes = {
    HOME_PAGE : (context) => HomePage(),
    DASHBOARD_PAGE : (context) => DashboardPage(),
    CART_PAGE : (context) => CartPage(),
    SETTING_PAGE : (context) => SettingPage(),
    WHICH_LIST : (context) => WhichList(),
    LOGIN_PAGE : (context) => LoginPage(),
    REGISTER_PAGE : (context) => RegisterPage(),
    SPLASH_PAGE : (context) => SplashPage(),
  };
}