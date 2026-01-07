// ignore_for_file: prefer_interpolation_to_compose_strings

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getxflutter/screens/ecom/ecommerce.dart';
import '../../contollers/home_controller.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  RxBool showsearch= false.obs;
  final MyController _receive = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE4E6E7),
      appBar: AppBar(title: showsearch.isFalse ?  const Text('Second Page'): Text(showsearch.toString()),actions:[Padding(
        padding: const EdgeInsets.all(5.0),
        child:IconButton(onPressed: (){showsearch.value=true;},icon: showsearch.isFalse ? const Icon(Icons.send):const Icon(Icons.cancel)),
      )],),
      body: ListView.builder(
        itemCount: _receive.mylist.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListTile(  
              onLongPress: (){
                openBottomSheet(index);
              },
              onTap: () {
                Get.to(()=>Ecommerce());
              },
              tileColor: Colors.green[400],
              shape:RoundedRectangleBorder(side:const  BorderSide(width: 1.1),borderRadius: BorderRadius.circular(8)),
              leading: CircleAvatar(child: Text("${index+1}"),),
              title: Text(_receive.mylist[index]['title'],textAlign: TextAlign.justify,style:const  TextStyle(fontWeight: FontWeight.bold),),
            ),
          );
        },
      ),
    );
  }
  
void openBottomSheet(index) {
  Get.bottomSheet(
     Padding(
       padding: const EdgeInsets.all(5.0),
       child:Card(
        color: Colors.black87,
        elevation: 10,
         child: Padding(
           padding: const EdgeInsets.all(10.0),
           child: RichText(text: TextSpan(children: [
            TextSpan(text:"${index+1}. ",style: const TextStyle(color: Colors.yellow,fontSize: 18,fontWeight: FontWeight.bold)),
            TextSpan(text:_receive.mylist[index]['body'],style: const TextStyle(color: Colors.amberAccent,fontSize: 20))])),
         ),
       ),
     ),
     backgroundColor: const Color(0xFFFFFFFF),
    shape:const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(topRight: Radius.circular(5),topLeft: Radius.circular(5)),
    ),
  );
}
}