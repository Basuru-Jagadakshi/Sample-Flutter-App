import 'dart:convert';

import 'package:test_app/models/product_model.dart';
import 'package:http/http.dart' as http;

class ApiService {

  //Fetch all products from the API
  Future<List<Product>> fetchAllProducts() async{
    const String url = "https://fakestoreapi.com/products";

    try{
      final response = await http.get(Uri.parse(url));

      if(response.statusCode == 200){
        List<dynamic> responseData = json.decode(response.body);
        List<Product> products = responseData.map((json){
          return Product.fromJson(json);
        }).toList();

        return products;
      }
      else{
        print("Failed to fetch products");
        throw Exception("Failed to fetch products");
      }
    } catch(error){
      print("Error:$error");
      throw Exception("Failed to fetch products");
    }
  }



  //Fetch a single product from API
  Future<Product> fetchSingleProduct(int id) async{

    final String url = "https://fakestoreapi.com/products/$id";

    try{

      final response = await http.get(Uri.parse(url));

      if(response.statusCode == 200){

        Product product = Product.fromJson(json.decode(response.body));
        return product;
      }
      else{
        print("Failed to fetch products");
        throw Exception("Failed to fetch products");
      }

    }catch(error){
      print("Error:$error");
      throw Exception("Failed to fetch product");
    }
  }




  //Add a product to the API
  Future<Product> addProduct(Product product) async{

    const String url = "https://fakestoreapi.com/products";

    try{

      final response  = await http.post(
        Uri.parse(url),
        headers: {"Content-Type":"application/json"},
        body: json.encode(product.toJson()),
      );

      print("response status code:${response.statusCode}");

      if(response.statusCode ==200 || response.statusCode == 201){

        print("response:${response.body}");
        Product newProduct = Product.fromJson(json.decode(response.body));
        return newProduct;
      }
      else{
        print("Failed to add product, status code:${response.statusCode}");
        print("response body:${response.body}");
        throw Exception("Failed to add product");
      }

    }catch(error){
      print("Error:$error");
      throw Exception("Failed to add product");
    }
  }


  //Upgrade a product in the API
  Future<Product> updateProduct(int id, Product product) async{
    final String url = "https://fakestoreapi.com/products/$id";

    try{

      final resposne = await http.put(
        Uri.parse(url),
        headers: {"Content-Type":"application/json"},
        body: json.encode(product.toJson()),
      );

      if(resposne.statusCode == 200){
        print("response:${resposne.body}");
        Product updateProduct = Product.fromJson(json.decode(resposne.body));
        return updateProduct;
      }
      else{
        print("Failed to update product, status code:${resposne.statusCode}");
        throw Exception("Failed to update product");
      }
    }catch(error){
      print("Error:$error");
      throw Exception("Failed to update product");
    }
  }


  //Delete product from the API
  Future<void> deleteProduct(int id) async{

    final String url = "https://fakestoreapi.com/products/$id";

    try{

      final response = await http.delete(Uri.parse(url));
      print("Response status code:${response.statusCode}");

      if(response.statusCode == 200){
        print("response body:${response.body}");
      }
      else{
        print("Failed to update product, status code:${response.statusCode}");
        throw Exception("Failed to delete product");
      }

    }catch(error){
      print("Error:$error");
      throw Exception("Failed to delete product");
    }
  }
}