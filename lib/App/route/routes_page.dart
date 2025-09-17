import 'package:assignment_9/App/bindings/home_bindings.dart';
import 'package:assignment_9/App/view_page/cart_view.dart';
import 'package:assignment_9/App/view_page/homepage.dart';
import 'package:get/get.dart';

class RoutesPage{
  static const String initialroute = '/home';
  static final routes=[
    GetPage(name: '/home', page: ()=> const Homepage(),binding: HomeBinding()),
    GetPage(name: '/cart', page: ()=> const CartView(), binding: HomeBinding()),
  ];
}