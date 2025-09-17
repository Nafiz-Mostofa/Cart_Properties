import 'package:assignment_9/App/view_page/product.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class HomeController extends GetxController{
  List<Product> list=[
    Product('Papaya', 'F1', '60', 'images/f1.png'),
    Product('Banana', 'F2', '5', 'images/f2.png'),
    Product('Banana', 'F3', '5', 'images/f3.png'),
    Product('Papaya', 'F4', '75', 'images/f4.png'),
    Product('Mixed Fruit', 'F5', '150', 'images/f5.png'),
    Product('Pineapple', 'F6', '100', 'images/f6.png'),
    Product('Rose Apple', 'F7', '50', 'images/f7.png'),
    Product('Apple', 'F8', '250', 'images/f8.png'),
    Product('Pears', 'F9', '40', 'images/f9.png'),
    Product('Cherry', 'F10', '50', 'images/f10.png'),
    Product('Kiwi', 'F11', '60', 'images/f11.png'),
    Product('Apple', 'F12', '220', 'images/f12.png'),
    Product('Watermelon', '120', '50', 'images/f13.png'),
    Product('Avocados', '100', '50', 'images/f14.png'),
  ];

  RxList<Product> cart=RxList<Product>([]);

  addtoCart(Product product){
    cart.add(product);
    cart.refresh();
  }

  ScrollController homescrollcontroller = ScrollController();

  removefromCart(int index){
    cart.removeAt(index);
    cart.refresh();
  }
}