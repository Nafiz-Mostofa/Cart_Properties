import "package:assignment_9/App/route/routes_page.dart";
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main(){
  runApp(const CartApp());
}

class CartApp extends StatelessWidget {
  const CartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Cart System',
      theme: ThemeData(
        primaryColor: Colors.amber,
        useMaterial3: true
      ),
      initialRoute: RoutesPage.initialroute,
      getPages: RoutesPage.routes,
      debugShowCheckedModeBanner: false,
    );
  }
}
