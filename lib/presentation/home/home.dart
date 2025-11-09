
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movie_page/presentation/details/details.dart';
import 'package:movie_page/utils/colors/colors.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  PageController pageController= PageController();
  @override
  Widget build(BuildContext context) {

    List <String> image=[
    "https://images.unsplash.com/photo-1535016120720-40c646be5580?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTB8fG1vdmllfGVufDB8fDB8fHww&auto=format&fit=crop&q=60&w=500",
"https://media.istockphoto.com/id/959115322/photo/movie-theater-with-projection-screen.webp?a=1&b=1&s=612x612&w=0&k=20&c=2wuOjRm-syBs91mrYi1NlCqVHCwPq9LKcpOEKxsrvMc=",
"https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTF8fG1vdmllfGVufDB8fDB8fHww&auto=format&fit=crop&q=60&w=500"


      ];







    return Scaffold(

      backgroundColor: AppColors.black,
      body: Column(


        children: [


          ///////////////////custom App bar/////////
        Padding(

          padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 20),
          child: Row(

            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
            Row(children: [
             Image.asset("assets/image/image1.png"),
              SizedBox(width: 10,),

                Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  Text("Welcome back",style: TextStyle(color: Colors.white),),
                  Text("User Name",style: TextStyle(color: Colors.white),),
                ],)
                ],),

          Row(

            children: [

              Image.asset("assets/image/image2.png"),
              SizedBox(width: 30,),
            Image.asset("assets/image/image3.png"),],)

                ],),
        ),




/////////////// Search/////////


          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20,),
            child:
            Row(children: [

              Expanded(
                  child: TextFormField(style: TextStyle(color: AppColors.deap),
                    decoration: InputDecoration(
                    hintText: "Search",
                      prefixIcon: Icon(Icons.search,),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8))),)),
            /////////////filter///////////
             SizedBox(width: 30,),
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  color: AppColors .grey,
                    borderRadius: BorderRadius.circular(8)),
                child: Image.asset("assets/image/image4.png"),

              )

            ],),
          ),


////////////////////slider///////////////////


          CarouselSlider(

            options: CarouselOptions(height: 400.0,autoPlay: true,
              onPageChanged: (index, reason) {
              setState(() {
                pageController = PageController(initialPage: index);
              });


              } ,),
            items: image.map((i) {
              return Builder(
                builder: (BuildContext context) {
                  return Container(
                    height: 100,
                      width: MediaQuery.of(context).size.width,
                      margin: EdgeInsets.symmetric(horizontal: 5.0),
                      decoration: BoxDecoration(

                        image: DecorationImage(image: NetworkImage(i)),
                        borderRadius: BorderRadius.circular(100)
                         //color: Colors.amber
                      ),
                      //child: Image.network(i),
                  );
                },
              );
            }).toList(),
          ),

          //////////////  dot effect/////////

          SmoothPageIndicator(
              controller: pageController,  // PageController
              count:  image.length,
              effect:  WormEffect(),  // your preferred effect
              onDotClicked: (index){
              }
          ),


///////////////text////////


        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25,vertical: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
            Text("Top Rating Movies",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white), ),
            Text("View all",style: TextStyle(fontSize: 18,color: Colors.white),),

          ],),
        ),

/////////////Movies tv series/////////
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child:
      Row(children: [
        Text("Movies",style: TextStyle(fontSize: 18,color: Colors.deepPurple),),
        SizedBox(width: 80,),
        Text("tv Series",style: TextStyle(fontSize: 18,color: Colors.white),),

          ],),
    ),


///////////////////image/////////////
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child:
            Row(children: [

              Image.asset("assets/image/image5.png"),
              SizedBox(width: 30,),
              Image.asset("assets/image/image6.png"),
              SizedBox(width: 30,),
              Image.asset("assets/image/image7.png"),
              SizedBox(width: 30,),
              Image.asset("assets/image/image8.png"),

            ],),
          ),


          /////////Favourite///////////
SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

              Text("My Favorite",style: TextStyle(fontSize: 22,color: Colors.white,),),

              Text("View all",style: TextStyle(fontSize: 12,color: Colors.white,),)



            ],
            ),
          ),

Container(
  height: 90,
  child: Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: Row(children: [
      Image.network("https://images.unsplash.com/photo-1761216466205-940be541402b?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHw0Mnx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=60&w=500"),
      SizedBox(width:30,),
     Image.network("https://plus.unsplash.com/premium_photo-1761210594096-38d74e09cd26?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHw1N3x8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=60&w=500"),
      SizedBox(width:30,),
    Image.network("https://images.unsplash.com/photo-1761165307483-8f293ad3f1e9?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHw1OHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=60&w=500"),
      SizedBox(width:30,),
      ElevatedButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context) => MovieDetails(),));
      }, child: Icon(Icons.add))

    ],),
  ),
)










])

    );
  }
}













