import 'package:flutter/material.dart';
import 'package:runway2/barWidget.dart';
import 'package:runway2/catgorieModel.dart';

import 'Coustemappbar.dart';

 class Productdietels extends StatefulWidget {
   final ProductsModel product;
   const Productdietels({super.key, required this.product});

   @override
   State<Productdietels> createState() => _ProductdietelsState();
 }

 class _ProductdietelsState extends State<Productdietels> {

   @override
   void initState() {
     super.initState();

     WidgetsBinding.instance.addPostFrameCallback((_) {
       showModalBottomSheet(
         isDismissible: false,
         context: context,
         isScrollControlled: true,
         barrierColor: Colors.transparent,
         backgroundColor: Colors.transparent,
         builder: (context) {
           return DraggableScrollableSheet(
             initialChildSize: 0.2,
             minChildSize: 0.2,
             maxChildSize: 0.8,
             expand: false,
             builder: (context, scrollController) {
               return Container(
                 width: double.infinity,
                 decoration: BoxDecoration(
                   color: Colors.white,
                   borderRadius: BorderRadius.vertical(
                     top: Radius.circular(25),
                   ),
                 ),

                 child: SingleChildScrollView(
                   controller: scrollController,

                   child: Padding(
                     padding: EdgeInsets.all(20),
                     child: Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [

                         Center(
                           child: Container(
                             width: 50,
                             height: 5,
                             decoration: BoxDecoration(
                               color: Colors.grey,
                               borderRadius: BorderRadius.circular(20),
                             ),
                           ),
                         ),

                         SizedBox(height: 20),

                         Text(
                           widget.product.name,
                           style: TextStyle(
                             fontSize: 16,
                             fontWeight: FontWeight.bold,
                           ),
                         ),

                         SizedBox(height: 20),

                         Row(
                           children: [
                             Text(
                              '\$${widget.product.price}',
                               style: TextStyle(
                                 fontSize: 18,
                                 fontWeight: FontWeight.bold,
                               ),
                             ),
                             Spacer(),
                             Icon(Icons.favorite_border),
                             SizedBox(width: 10,),
                             Text('450')
                           ],
                         ),
                         SizedBox(height: 10 ,),
                         Container(
                          padding: EdgeInsets.symmetric(horizontal: 10 , vertical: 8),
                           decoration: BoxDecoration(
                             border: Border.all(
                               width: 1,
                               color: Colors.black12
                             ),
                             borderRadius: BorderRadius.circular(4)
                           ), 
                           child: Row(
                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                             children: [
                               Row(
                                 children: [
                                   Text('Select colour'  , style: TextStyle(fontWeight: FontWeight.w500)),
                                   SizedBox(width: 5,),
                                   Column(
                                     children: [
                                       Icon(Icons.keyboard_arrow_up_outlined, size: 17
                                         ,),
                                       Icon(Icons.keyboard_arrow_down_outlined , size: 17,),
                                     ],
                                   )
                                 ],
                               ),
                               Container(
                                 width: 1,
                                 height: 31,
                                 color: Colors.grey.shade300,
                               ),
                               Row(
                                 children: [
                                   Text('Select size' , style: TextStyle(fontWeight: FontWeight.w500),),
                                   SizedBox(width: 5,),
                                   Column(
                                     children: [
                                       Icon(Icons.keyboard_arrow_up_outlined , size: 17
                                         ,),
                                       Icon(Icons.keyboard_arrow_down_outlined , size: 17,),
                                     ],
                                   )
                                 ],
                               ),
                             ],
                           ),
                         ),
                          SizedBox(height: 10 ,),
                         SizedBox(
                           width: double.infinity,
                           height: 60,
                           child: ElevatedButton(
                             style: ElevatedButton.styleFrom(
                               shape: RoundedRectangleBorder(
                                 borderRadius: BorderRadiusGeometry.circular(8)
                               ),
                               backgroundColor: Colors.black
                             ),
                             onPressed: () {},
                             child: Text("Add to BAG".toUpperCase() , style: TextStyle(fontWeight: FontWeight.bold , fontSize: 18 , color: Colors.white),),
                           ),
                         ),

                         SizedBox(height: 10 ,),
                         
                         Barwidget(
                             iconrigt: Icons.delivery_dining,
                             iconScroll: Icons.delivery_dining,
                             name: ' Free delivery'
                         ),
                         Barwidget(
                             iconrigt: Icons.delivery_dining,
                             iconScroll: Icons.delivery_dining,
                             name: ' Free return'
                         ),
                         SizedBox(height: 10 ,),
                         Text('About Product' , style: TextStyle(fontWeight: FontWeight.w600 , fontSize: 16),),
                         SizedBox(height: 10 ,),

                         Barwidget(
                             iconrigt: Icons.chat_outlined,
                             iconScroll: Icons.arrow_drop_up_outlined,
                             isScroll: true,
                             name: ' Product details'
                         ),
                         SizedBox(height: 5 ,),
                         Barwidget(
                             iconrigt: Icons.camera_rear_outlined,
                             iconScroll: Icons.arrow_drop_down_outlined,
                             isScroll: true,
                             name: 'Brand'
                         ),
                         SizedBox(height: 5 ,),

                         Barwidget(
                             iconrigt: Icons.format_size,
                             iconScroll: Icons.arrow_drop_down_outlined,
                             isScroll: true,
                             name: 'Size and fit'
                         ),
                         SizedBox(height: 5 ,),
                         Barwidget(
                             iconrigt: Icons.access_time,
                             iconScroll: Icons.arrow_drop_down_outlined,
                             isScroll: true,
                             name: 'History'
                         ),
                         SizedBox(height: 10,),

                         Row(
                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                           children: [
                             Text('You might also like'),
                             Text('View all')
                           ],
                         ),
                         SizedBox(height: 10,),
                         SingleChildScrollView(
                           scrollDirection: Axis.horizontal,
                           child: Row(
                             children: List.generate(ProductsModel.products.length, (index){
                               final pro = ProductsModel.products[index];
                               return Container(
                                 margin: EdgeInsets.only(left: 10),
                                 height: 150,
                                 width: 150,
                                 decoration: BoxDecoration(
                                     color: Color(0xffECECEC),
                                     borderRadius: BorderRadiusGeometry.circular(8)
                                 ),
                                 child: Image.asset(pro.image, fit: BoxFit.contain,) ,
                               );

                             })
                           ),
                         )

                       ],
                     ),
                   ),
                 ),
               );
             },
           );
         },
       );
     });


   }

   @override
   Widget build(BuildContext context) {
     return Scaffold(
       backgroundColor: Color(0xffECECEC),
      appBar: Coustemappbar(
        title: 'men',
        prefix: Icons.arrow_back,
        safix: Icons.shopping_bag_outlined,
        ontap: () {
          Navigator.of(context).pop();
          Navigator.of(context).pop();
        },
      ),
       body: Column(
         children: [


       Container(
       padding: EdgeInsets.all(8),
       decoration: BoxDecoration(
         border: Border.all(color: Colors.black12, width: 1),
       ),
       child: Row(
         spacing: 7,
         children: [
           Text('Sort by', style: TextStyle(fontWeight: FontWeight.w600)),
           Icon(Icons.sort),
           Spacer(),
           Icon(Icons.filter_list_alt),
           Text('Filter', style: TextStyle(fontWeight: FontWeight.w600)),
           Icon(Icons.grid_view),
           Icon(Icons.group),
         ],
       ),
     ),

           Container(
               height: 430,
               child: Image.asset(widget.product.image,fit: BoxFit.cover,)),


         ],
       ),

     );
   }
 }