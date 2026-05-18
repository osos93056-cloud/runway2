import 'package:flutter/material.dart';
import 'package:runway2/Coustemappbar.dart';
import 'package:runway2/ProductDietels.dart';
import 'package:runway2/catgorieModel.dart';

class Products extends StatefulWidget {
  const Products({super.key});

  @override
  State<Products> createState() => _ProductsState();
}

class _ProductsState extends State<Products> {

  int? selctedindex;


  bool isfavorite = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Coustemappbar(
        title: 'men',
        prefix: Icons.arrow_back,
        safix: Icons.shopping_bag_outlined,
        ontap: () {
          Navigator.pop(context);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5.0),
        child: Column(
          children: [
            Filter(),

            Expanded(
              child: GridView.builder(
                itemCount: ProductsModel.products.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  childAspectRatio: 1/1/2.2,
                  crossAxisCount: 2,
                  mainAxisSpacing: 5,
                  crossAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  final product = ProductsModel.products[index];
                  return GestureDetector(
                    onDoubleTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (c)=> Productdietels(product: product)));
                    },
                    onTap: (){
                       setState(() {
                         selctedindex = index;
                       });
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Color(0xffECECEC),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          height: 255,
                          width: 200,
                          child: Image.asset(product.image),
                        ),
                        Text(product.name ,maxLines: 1,style: TextStyle(overflow: TextOverflow.ellipsis),),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [Text('\$${product.price}' , style: TextStyle(fontWeight: FontWeight.bold),),
                              GestureDetector(

                                  child: Icon( product.isfavorite ? Icons.favorite : Icons.favorite_border , color: product.isfavorite ? Colors.red : Colors.black ),
                                onTap: (){
                                    setState(() {
                                      product.isfavorite =! product.isfavorite;
                                    });
                                },
                              )]),
                        SizedBox(height: 8,),

                       selctedindex == index ? SizedBox(
                          width: double.infinity,
                          height: 40,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadiusGeometry.circular(8)
                                ),
                                backgroundColor: Colors.black
                            ),
                            onPressed: () {
                              setState(() {
                                ProductsModel.cart.add(product);
                              });
                            },
                            child: Text("Add to BAG".toUpperCase() , style: TextStyle(fontWeight: FontWeight.bold , fontSize: 18 , color: Colors.white),),
                          ),
                        ) : SizedBox.shrink()
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget Filter() {
  return Container(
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
  );
}
