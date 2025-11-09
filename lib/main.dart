
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:movie_page/core/routes/routes.dart';

main (){
  runApp(MyApp());


}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(

      debugShowCheckedModeBanner: false,
     initialRoute: AppRoutes.homeScreen,
      getPages: AppRoutes.myPage,



    );









  }
}

