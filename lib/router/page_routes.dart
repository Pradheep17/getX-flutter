// ignore_for_file: depend_on_referenced_packages
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getxflutter/main.dart';
import 'package:getxflutter/screens/dashboard/dashboard.dart';
import 'package:getxflutter/screens/login/login_page.dart';

import '../screens/home/home_page.dart';
class PageRouters{
  static String authendicationPage ="/auth";
  static String homePage ="/home";
  static String dashboardPage ="/dashboard";
}

final pages=[
  GetPage(name: PageRouters.authendicationPage,
   page: ()=> const LoginScreen()),
  GetPage(name: PageRouters.homePage,
   page: ()=> const HomePage()),
  GetPage(name: PageRouters.dashboardPage,
   page: ()=> const DashboardPage()),
];

/// User cannot go to the dashboard screen if he doesn’t have a login token.
class RouteGuard extends GetMiddleware { 
  RouteSettings redirects(String route) { 
    return RouteSettings(name:PageRouters.authendicationPage);
    } 
    }