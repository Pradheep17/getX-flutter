import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'router/page_routes.dart';
import 'service/apiservice/apiservice.dart';

void main() {
  Get.put(ApiService());
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialRoute: PageRouters.authendicationPage,
      getPages: pages,
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.purple,
      ),
    );
  }
}
