import 'package:assignment_9/App/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Homepage extends GetView<HomeController> {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text(
            "Frooti",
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
            controller: controller.homescrollcontroller,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(5),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, crossAxisSpacing: 5, mainAxisSpacing: 5),
              itemCount: controller.list.length,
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
                              child: Image.asset(controller.list[index].img,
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
                                Text(" Name: ${controller.list[index].name} "),
                          ),
                        ),
                        Positioned(
                          bottom: 5,
                          right: 10,
                          child: IconButton(
                            tooltip: 'Add to Cart',
                            hoverColor: Colors.blue,
                            style: IconButton.styleFrom(
                              elevation: 5,
                              backgroundColor: Colors.white,
                            ),
                            onPressed: () {
                              showDialog(context: context, builder: (childcontext)=>AlertDialog(
                                title: const Text("Confirmation"),
                                content: const Text("Do you want to add the product to the cart?"),
                                actions: [
                                  ElevatedButton(onPressed:(){
                                    Navigator.pop(childcontext,'No');
                                  }, child: const Text("No")),
                                  ElevatedButton(onPressed:(){
                                    controller.addtoCart(controller.list[index]);
                                    Navigator.pop(childcontext);
                                  }, child: const Text("Yes")),
                                ],
                              ),);
                            },
                            icon: const Icon(
                              Icons.add_shopping_cart_outlined,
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
                                " Price: ${controller.list[index].price}৳ "),
                          ),
                        ),
                      ],
                    ),
                  ));
        }),
    );
  }
}
