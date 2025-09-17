import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/home_controller.dart';

class CartView extends GetView<HomeController> {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Cart",
          style: TextStyle(
              fontSize: 30, fontWeight: FontWeight.bold, color: Colors.black),
        ),
        titleSpacing: 1,
        centerTitle: true,
        toolbarHeight: 65,
        backgroundColor: Colors.green,
        actions: [
          Obx(() {
            return IconButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/cart');
                },
                icon: Row(
                  children: [
                    const Icon(
                      Icons.shopping_cart,
                      size: 30,
                      color: Colors.black,
                    ),
                    Text(
                      '${controller.cart.length}',
                      style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black),
                    ),
                  ],
                ));
          }),
          const SizedBox(
            width: 15,
          ),
        ],
      ),
      body: Obx(() {
        print(controller.cart.length);
        return GridView.builder(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(5),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, crossAxisSpacing: 5, mainAxisSpacing: 5),
            itemCount: controller.cart.length,
            itemBuilder: (context, index) => Container(
              height: 150,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 3),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Stack(
                children: [
                  Positioned(
                    child: SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: Image.asset(controller.cart[index].img,
                            fit: BoxFit.cover)),
                  ),
                  Positioned(
                    bottom: 25,
                    left: 10,
                    child: Container(
                      decoration: BoxDecoration(
                          color: Colors.white,
                          border:
                          Border.all(color: Colors.black, width: 1)),
                      child:
                      Text(" Name: ${controller.cart[index].name} "),
                    ),
                  ),
                  Positioned(
                    bottom: 5,
                    right: 10,
                    child: IconButton(
                      tooltip: 'Remove from Cart',
                      hoverColor: Colors.blue,
                      style: IconButton.styleFrom(
                        elevation: 5,
                        backgroundColor: Colors.white,
                      ),
                      onPressed: () {
                        showDialog(context: context, builder: (childcontext)=>AlertDialog(
                          title: const Text("Confirmation"),
                          content: const Text("Do you want to remove the product from the cart?"),
                          actions: [
                            ElevatedButton(onPressed:(){
                              Navigator.pop(childcontext,'No');
                            }, child: const Text("No")),
                            ElevatedButton(onPressed:(){
                              controller.removefromCart(index);
                              Navigator.pop(childcontext);
                            }, child: const Text("Yes")),
                          ],
                        ),);
                      },
                      icon: const Icon(
                        Icons.remove_shopping_cart_outlined,
                        color: Colors.lightBlue,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 3,
                    left: 10,
                    child: Container(
                      decoration: BoxDecoration(
                          color: Colors.white,
                          border:
                          Border.all(color: Colors.black, width: 1)),
                      child: Text(
                          " Price: ${controller.cart[index].price}৳ "),
                    ),
                  ),
                ],
              ),
            ));
      }),
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.pushNamed(context, '/home');
      },
        tooltip: 'Dashboard',
      child: const Icon(Icons.home)
      ),
    );
  }
}