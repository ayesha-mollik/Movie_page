
import 'package:get/get.dart';
import 'package:movie_page/presentation/details/details.dart';
import 'package:movie_page/presentation/home/home.dart';

class AppRoutes {
  static const String homeScreen = "/homeScreen";
  static const String movieDetails = "/movieDetails";


 static List <GetPage> myPage = [

    GetPage(name: homeScreen, page:() => HomeScreen(),),

    GetPage(name: movieDetails, page:() => MovieDetails(),)

  ];

}























