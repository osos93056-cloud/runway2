import 'package:flutter/material.dart';
import 'package:runway2/catgorieModel.dart';

class Coustemappbar extends StatelessWidget implements PreferredSizeWidget {
  const Coustemappbar({
    super.key,
    required this.title,
    required this.prefix,
    required this.safix, this.ontap,
  });
  final String title;
  final IconData prefix;
  final IconData safix;
  final Function()? ontap;

  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(70);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      scrolledUnderElevation: 0.0,
      centerTitle: true,
      title: Text(title , style: TextStyle(fontWeight: FontWeight.bold),),
      actions: [

        PopupMenuButton(
          child: Icon(safix),
            itemBuilder: (context){

              return ProductsModel.cart.map((product){
                return PopupMenuItem(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(8),
                            margin: EdgeInsets.only(top: 5),
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(

                              color: Colors.white,
                              border: Border.all(width: 1 , color: Colors.black38),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(product.image , fit: BoxFit.contain,)),
                          ),

                          SizedBox(width: 10,),

                          Text(product.name),
                          InkWell(
                            onTap: (){
                              ProductsModel.cart.remove(product);
                            },
                              child: Icon(Icons.delete, color: Colors.red,))

                        ],
                      ),
                    )
                );
              }).toList();
            }
        )
      ],
    );
  }
}
