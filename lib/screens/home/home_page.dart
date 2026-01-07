import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getxflutter/screens/dashboard/dashboard.dart';
import '../../contollers/home_controller.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final MyController _controller = Get.put(MyController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('API to fecth the data')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(() => _controller.isLoading
                ? const CircularProgressIndicator()
                : const Text('Data Loaded')),
            ElevatedButton (
              onPressed: () async{
              await _controller.fetchData();
              Get.to(()=> const DashboardPage(),transition:Transition.zoom);
              },
              child:const  Text('Fetch Data'),
            ),
          ],
        ),
      ),
    );
  }
}