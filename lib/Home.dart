import 'package:flutter/material.dart';
import 'package:runway2/Coustemappbar.dart';
import 'package:runway2/Products.dart';
import 'package:runway2/catgorieModel.dart';
import 'package:video_player/video_player.dart';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late VideoPlayerController _controller;
  
  List<CatgorieModel> catgories = [
    
    CatgorieModel(image: 'assets/categories/image2.png', name: 'Women'),
    CatgorieModel(image: 'assets/categories/image.png', name: 'men'),
    CatgorieModel(image: 'assets/categories/image (1).png', name: 'Kids'),
    CatgorieModel(image: 'assets/categories/image (2).png', name: 'Deals'),

  ];
  
  @override
  void initState() {
   _controller = VideoPlayerController.asset('assets/267241.mp4')..initialize().then((_){
     setState(() {
       _controller..setLooping(true)..play();
     });

   });
    super.initState();
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SafeArea(
        child: Stack(
          children: [
            SizedBox(
              width: double.infinity,
              child: AspectRatio(
                 aspectRatio: _controller.value.aspectRatio,
                  child: VideoPlayer(_controller)),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              color: Colors.white,
              width: double.infinity,
              height : 60 ,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
        
                  Icon(Icons.menu),
                  Text('Runway' , style: TextStyle(fontWeight: FontWeight.bold , fontSize: 18),),
                  Icon(Icons.notifications_none),
        
                ],
        
              )  ,
            ),
            Positioned(
              bottom: 0,
              right: 0,
              left: 0,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10 , vertical: 20),
                color: Colors.white,
                width: double.infinity,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    spacing: 30,
                    children: List.generate(catgories.length, (index){
                      final catgoti = catgories[index];
                      return GestureDetector(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (c)=> Products() ));
                        },
                        child: Column(
                          children: [

                            Image.asset(catgoti.image , height: 60,width: 60,fit: BoxFit.cover,),
                            SizedBox(height: 5,),
                            Text(catgoti.name)

                          ],
                        ),
                      );

                    })
                  ),
                )  ,
              ),
            ),
        
        
          ],
        
        ),
      )

    );
  }
}
