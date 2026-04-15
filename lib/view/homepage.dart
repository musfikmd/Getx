import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controler.dart';
import 'floatingbuttn.dart';

class Homepages extends StatefulWidget {
  const Homepages({super.key});

  @override
  State<Homepages> createState() => _HomepageState();
}

class _HomepageState extends State<Homepages> {

  CounterController controller = Get.put(CounterController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title:Text("Getx practices") ,
      ),
       body:Column(
         mainAxisAlignment: MainAxisAlignment.center,
         children: [
           Center(
             child:Obx((){
               return Text(controller.counter.toString(),
               style: TextStyle(fontSize: 30),);
             }) ,
           )
         ],
       ),



       //Column(
      //   children: [
      //     Card(
      //       child: ListTile(
      //         onTap: (){
      //           Get.defaultDialog(
      //             title: "this is title",
      //             middleText: "main message",
      //               // Eitar Modde chaile column o use kora jabe
      //             textCancel: "ok"
      //           );
      //         },
      //         title:Text("dialog box"),
      //         subtitle: Text("with Getx"),
      //       ),
      //     ),
      //     Card(
      //       child: ListTile(
      //         onTap: (){
      //           Get.bottomSheet(
      //             backgroundColor: Colors.grey,
      //             Container(
      //               height: 300,
      //               width: double.infinity,
      //               child: Column(
      //                 children: [
      //                   ListTile(
      //                     onTap:(){
      //                       Get.changeTheme(ThemeData.light());
      //                       Navigator.pop(context);
      //                   },
      //                     title: Text("Light mode"),
      //                     trailing: Icon(Icons.light_mode),
      //                   ),
      //                   ListTile(
      //                     onTap:(){
      //                       Get.changeTheme(ThemeData.dark());
      //                       Navigator.pop(context);},
      //                     title: Text("dark mode"),
      //                     trailing: Icon(Icons.dark_mode),
      //                   ),
      //                 ],
      //               ),
      //             )
      //           );
      //         },
      //         title:Text("bottomshet"),
      //         subtitle: Text("with Getx"),
      //       ),
      //     ),
      //     Container(
      //       height: Get.height-250,
      //       width:Get.width ,
      //       color: Colors.grey,
      //     )
      //   ],
      // ),
        floatingActionButton:FloatingActionButton(onPressed: (){
          controller.Decreament();
        },
        child:Icon(Icons.navigate_next_outlined),
        ) ,



      // Center(
      //   child: TextButton(onPressed: (){
      //     Get.snackbar(
      //         "my snacbar",
      //         "i am snackbar",
      //     backgroundColor: Colors.green,
      //       snackPosition: SnackPosition.BOTTOM,
      //       animationDuration: Duration(seconds: 5),
      //       colorText: Colors.black,
      //       icon: Icon(Icons.flutter_dash)
      //     );
      //   },
      //
      //       child: Text("Show Snackbar")),
      // ) ,
    );
  }
}
