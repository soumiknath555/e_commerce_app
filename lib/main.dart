import 'package:ecomarce_app/data/helper/api_helper.dart';
import 'package:ecomarce_app/data/repojitry/product_repo.dart';
import 'package:ecomarce_app/data/repojitry/user_repo.dart';
import 'package:ecomarce_app/routes/app_routes.dart';
import 'package:ecomarce_app/ui/dashboard/bloc/product_bloc.dart';
import 'package:ecomarce_app/ui/sing_up/bloc/user_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main  (){
  runApp(
    MultiBlocProvider(providers: [
      BlocProvider(create: (context) => UserBloc(userRepo: UserRepo(apiHelper: ApiHelper()))),
      BlocProvider(create: (context) => ProductBloc(productRepository: ProductRepository(apiHelper: ApiHelper())))
    ], child: MyApp())
  );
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