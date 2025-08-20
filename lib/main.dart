import 'package:ecomarce_app/routes/app_routes.dart';
import 'package:flutter/material.dart';

void main  (){
  runApp(MyApp());
}

class MyApp  extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      initialRoute: AppRoutes.SPLASH_PAGE,
      routes: AppRoutes.routes,
    );
  }
}