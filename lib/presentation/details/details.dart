import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:movie_page/utils/colors/colors.dart';

class MovieDetails extends StatelessWidget {
  const MovieDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     backgroundColor: AppColors.black,
      body: Column(children: [
        SizedBox(height: 30,),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
/////////////text////////////////////////
          Text("Movie Details",style: TextStyle(color: Colors.white,fontSize: 20),)

        ],),


      //////////////Image/////////////
        Container(
          height: 300,

          child: Image.asset("assets/image/image9.png"),
        ),

Padding(
  padding: const EdgeInsets.symmetric(horizontal: 20),
  child: Container(
    height: 60,
    width: 900,
    //color: AppColors.blue,
decoration: BoxDecoration(
    color: AppColors.blue,
    borderRadius: BorderRadius.circular(8)),

    ////////////// Button///////////////////

    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Add to Favourite",style: TextStyle(color: Colors.white,fontSize: 20,),),
      ],
    ),
    
  ),
),

 ////////////Text///////////////

 SizedBox(height: 20,),
 Padding(
   padding: const EdgeInsets.symmetric(horizontal: 20),
   child: Text("AVATAR 2024: Superhero FXL Action Movies 2024 in English",style: TextStyle(fontSize: 20,color: Colors.white),),
 ),


/////////////dynamic///////////
SizedBox(height: 20,),
Container(

  child: Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: Row(

      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [

      Text("Release date",style: TextStyle(color: Colors.white,fontSize: 15),),
      Text("Genre",style: TextStyle(color: Colors.white,fontSize: 15),)


    ],),
  ),
),


/////////////december Text//////////

Padding(
  padding: const EdgeInsets.symmetric(horizontal:  20),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [

      Text("December 9, 2017",style: TextStyle(color: Colors.white,fontSize: 20),),
  Row(children: [

    Text("Action",style: TextStyle(color: Colors.white,fontSize: 20),),
    SizedBox(width: 8,),
    Text("Sci-Fi",style: TextStyle(color: Colors.white,fontSize: 20),)


  ],)

    ],

  ),
),

/////////////////////Long text//////////

Padding(
  padding: const EdgeInsets.symmetric(horizontal: 20),
  child: Column(

    children: [

    Text("Synopsis",style: TextStyle(fontSize: 16,color: Colors.white,),),

    Text("Rey (Daisy Ridley) finally manages to find the legendary Jedi knight, Luke Skywalker (Mark Hamill) on an island with a magical aura. The heroes of The Force Awakens including Leia, Finn",style: TextStyle(fontSize: 13,color: Colors.white),)

  ],),
),
        
/////////////////Last Image//////////////////////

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
             

            ],),
          ),
        )


      ],),

    );
  }
}
