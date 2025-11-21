import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/items.dart';

class ApiService {
  static const String baseUrl = "https://68b6814f73b3ec66cec1b8b6.mockapi.io/Items";

  Future<List<Items>> fetchProducts() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((json) => Items.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load products");
    }
    /* 
    if(response.statusCode == 200){
      List data=jsonDecode(response.body);
      List<Items> product=[];
      for(var element in data)
      {
       product.add(Items.fromJson(element));
      }
      return product;
    }
    else
    {
    throw Exception("Failed to load products");
    }
    
    
     */



  }
}
