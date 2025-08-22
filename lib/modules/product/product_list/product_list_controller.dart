import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supermarket/models/product_model.dart';
import 'package:supermarket/repositories/product_repository.dart';

class ProductListController extends GetxController {
  final ProductRepository repository;

  ProductListController({required this.repository});

  final _products = <ProductModel>[].obs;
  final controllerSearch = TextEditingController();
  final q = ''.obs;

  List<ProductModel> get products {
    return _products.where((p) => (p.name).contains(q.value)).toList();
  }

  @override
  void onClose() {
    controllerSearch.dispose();
    super.onClose();
  }

  @override
  void onInit() {
    controllerSearch.addListener(() {
      q.value = controllerSearch.text.toUpperCase();
    });
    findAllProducts();
    super.onInit();
  }

  void findAllProducts() {
    _products.value = repository.findAll();
  }

  void addProduct(ProductModel product) {
    _products.add(product);
  }

  void editProduct(ProductModel product) {
    final index = _products.indexWhere((p) => p.id == product.id);
    if (index != -1) {
      _products[index] = product;
    }
  }

  void deleteProduct(ProductModel product) {
    _products.removeWhere((p) => p.id == product.id);
    repository.delete(id: product.id);
  }
}
