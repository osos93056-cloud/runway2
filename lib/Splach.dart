 import 'package:flutter/material.dart';
import 'package:runway2/anmition.dart';

import 'Home.dart';


 class Splach extends StatefulWidget {
   const Splach({super.key});

   @override
   State<Splach> createState() => _SplachState();
 }

 class _SplachState extends State<Splach> {


   @override
  void initState() {
    Future.delayed(Duration(milliseconds: 2000 , ),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (c)=> Home() ));
    });
    super.initState();
  }

   @override
   Widget build(BuildContext context) {
     return Scaffold(

       body: Center(
         child: Column(
           mainAxisAlignment: MainAxisAlignment.center,

           children: [

             Image.asset('assets/Runway.png'),
             SizedBox(height: 2,),
             // Image.asset('assets/Rectangle 9.png')
             Center(child: MoveImage(image: 'assets/Rectangle 9.png' ,))

           ],

         ),
       ),

     );
   }
 }
