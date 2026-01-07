import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../service/apiservice/apiservice.dart';

class MyController extends GetxController {
  final ApiService _apiService = ApiService();
  final _isLoading = false.obs;
  bool get isLoading => _isLoading.value;
  List<dynamic> mylist =<dynamic>[].obs;

 Future fetchData() async {
    try {
      _isLoading.value = true;
      final response = await _apiService.fetchData();
      // Handle the response here (e.g., update variables, parse data, etc.
      print(response.data);
      mylist=response.data;
      _isLoading.value = false;
      Get.snackbar("Heyyy!!!", "Data Fected Successfully..!",colorText: Colors.black87);
    } catch (error) {
      _isLoading.value = false;
      Get.snackbar(error.toString(), "Something went Wrong..!",colorText: Colors.redAccent);
      rethrow; 
      // Handle error (e.g., show error message, retry logic, etc.)
    }
  }
}
