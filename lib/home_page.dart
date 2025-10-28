import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:untitled/Product_model.dart';
import 'package:untitled/home_controller.dart';
import 'package:untitled/product_shimmer.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  HomeController homeController = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Products List')),

      body: GetBuilder<HomeController>(
        builder: (_) {
          return  homeController.isLoading? ProductShimmer():
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount:2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15
              ),

              itemCount: homeController.products.length,
              itemBuilder: (context, index) {
                Product_model product = homeController.products[index];
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                     child: Column(
                       children: [
                         Image.network(product.image!,
                           height: 70.0,
                           width: 70.0,

                         ),
                         SizedBox(height: 8.0),
                         Text(product.title!,
                         overflow: TextOverflow.ellipsis,
                         style: TextStyle(
                           fontSize: 18.0,
                         ),
                         ),
                         SizedBox(height: 8.0),
                         Row(
                           mainAxisAlignment:MainAxisAlignment.spaceBetween,
                           children: [
                             Row(
                               children: [
                                 Text("Price: ",
                                   style: TextStyle(fontWeight: FontWeight.bold
                                 ),),
                                 Text(product.price.toString(),
                                   style: TextStyle(fontWeight: FontWeight.bold
                                 ),),
                               ],
                             ),

                             Row(
                               children: [
                                  Icon(Icons. star_rate,color: Colors.orange,size: 18.0,),

                                 Text(product.rating!. rate. toString(),
                                   style: TextStyle(fontWeight: FontWeight.bold
                                 ),),
                               ],
                             )
                           ],
                         )
                       ],
                     ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
