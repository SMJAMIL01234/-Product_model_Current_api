import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:untitled/Product_model.dart';
import 'package:untitled/home_service.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class HomeController extends GetxController {
  late HomeService homeService;

  List<Product_model> products = [];
  List<String> categories = []; // Assuming categories are just Strings

  bool isLoading = false;
  bool isCategoryLoading = false;

  @override
  void onInit() {
    homeService = HomeService();
    getProducts();
    getCategories();
    super.onInit();
  }

  void getProducts() async {
    try {
      isLoading = true;
      update();
      http.Response response = await homeService.getProducts();
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        for (int i = 0; i < data.length; i++) {
          products.add(Product_model.fromJson(data[i]));
        }
      }
    } catch (e) {
      print("Error in getProducts: $e");
    } finally {
      isLoading = false;
      update();
    }
  }

  void getCategories() async {
    try {
      isCategoryLoading = true;
      update();

      http.Response response = await homeService.getCategories();
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        for (int i = 0; i < data.length; i++) {
          categories.add(data[i]);
        }
      } else {
        print("Something went wrong while fetching categories");
      }

    } catch (e) {
      print("Error in getCategories: $e");
    } finally {
      isCategoryLoading = false;
      update();
    }
  }
}
