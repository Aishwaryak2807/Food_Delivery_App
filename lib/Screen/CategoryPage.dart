import 'package:flutter/material.dart';
import '../data/products.dart';
import '../models/product.dart';
class CategoryPage extends StatefulWidget {
  final String categoryName;
  const CategoryPage({super.key, required this.categoryName});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  final TextEditingController _searchController=TextEditingController();
  late Map<String,List<Product>> _initialFoods; // currently displayed list
  late Map<String,List<Product>> _searchedFoods;

@override
  void initState(){
    super.initState();
    _initialFoods=Map<String,List<Product>>.of(categoryProducts);
    _searchedFoods=Map<String,List<Product>>.of(categoryProducts);
  }
//   void _searchFoods(String query) {
//   final results = _initialFoods.where((food) {
//     return food.title.toLowerCase().contains(query.toLowerCase());
//   }).toList();

//   setState(() {
//     _searchedFoods = results;
//   });
// }
void _searchFoods(String query) {
  if (query.isEmpty) {
    setState(() {
      _searchedFoods = Map<String, List<Product>>.of(_initialFoods);
    });
    return;
  }

  Map<String, List<Product>> results = {};

  _initialFoods.forEach((category, products) {
    final filtered = products.where((product) =>
      product.title.toLowerCase().contains(query.toLowerCase())
    ).toList();

    if (filtered.isNotEmpty) {
      results[category] = filtered;
    }
  });

  setState(() {
    _searchedFoods = results;
  });
}




  @override
  Widget build(BuildContext context) {
    String key = widget.categoryName.toLowerCase().replaceAll(' ', '');
    if (key == 'fruittart') key = 'fruit';
    if (key == 'choco') key = 'chocoBased';
    // keys like 'creams', 'baked', 'frozen' already match after normalization
  //final products = categoryProducts[key] ?? [];
    final products = _searchedFoods[key] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.categoryName,style: TextStyle(color: Colors.white)),
         backgroundColor: Color.fromARGB(255, 140, 91, 144),
      ),
      body:
      Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(5),
                    //height: 45,
                    padding: EdgeInsets.only(
                      left: 5,
                    ), //-- used height so that ripple effect appears completely
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Material(
                      // grey color used--ripple doesn't show, so making color transparent by material widget
                      color: Colors.transparent,

                      // child: InkWell(
                      //   //for ripple effect
                      //   borderRadius: BorderRadius.circular(20),
                      //   onTap: () {},
                      //   child: Row(
                      //     children: [
                      //       Icon(Icons.search), //can give icons
                      //       SizedBox(width: 10), // adds space
                      //       Text(
                      //         "Search Foods",
                      //         style: TextStyle(color: Colors.black45),
                      //       ),
                      //     ],
                      //   ),
                      // ), // search bar
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: "Search Foods",

                          // suffixIcon: _searchController.text.isEmpty
                          // ? null
                          // : IconButton(
                          //     icon: Icon(Icons.clear),
                          //     onPressed: () {
                          //       _searchController.clear();
                          //       _filterFoods('');
                          //     },
                          //   ),
                          border: InputBorder.none,
                          icon: Icon(Icons.search),
                        ),
                        onChanged:(value){
                _searchFoods(value);
                  },
                        
                      ),
                    ),
                  ),
                ),

              
              ],
            ),
            // 🔍 Search Bar
            // TextField(
            //   controller: _searchController,
            //   decoration: InputDecoration(
            //     hintText: 'Search Foods...',
            //     prefixIcon: Icon(Icons.search),
            //     border: OutlineInputBorder(
            //       borderRadius: BorderRadius.circular(12),
            //     ),
            //   ),
            //   onChanged:(value){
            //     _searchFoods(value);
            //   } ,
            // ),
            SizedBox(height: 20),

      
      
      Expanded(
        child: _searchedFoods.isEmpty?Center(child:Text('No results found')):
        GridView.builder(
          shrinkWrap:true,
         // physics: NeverScrollableScrollPhysics(),
          gridDelegate:
         SliverGridDelegateWithFixedCrossAxisCount(
          childAspectRatio: 0.75,
          crossAxisCount: 2,
          mainAxisSpacing:5,
          crossAxisSpacing:5,
          ),
          itemCount:  products.length,
           itemBuilder: (context, index)
           {
             final product = products[index];
             return Card(
             // margin: EdgeInsets.all(8),
             color:Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20),
                ),),
        
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                    child: Image.asset(product.imageUrl, height: 150, width: double.infinity, fit: BoxFit.cover)),
                  Padding(
                    padding: const EdgeInsets.all(5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(product.title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        SizedBox(height: 5),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.green, size: 18),
                            SizedBox(width: 4),
                            Text("${product.rating} (${product.reviews} ratings)", style: TextStyle(fontSize: 12, color: Colors.black54)),
                            Spacer(),
                            Text("\$${product.price}", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
           },),
      )
      
      
      
      
      //  ListView.builder(
      //   itemCount: products.length,
      //   itemBuilder: (context, index) {
      //     final product = products[index];
      //     return Card(
      //       margin: EdgeInsets.all(8),
      //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      //       child: Column(
      //         crossAxisAlignment: CrossAxisAlignment.start,
      //         children: [
      //           Image.network(product.imageUrl, height: 150, width: double.infinity, fit: BoxFit.cover),
      //           Padding(
      //             padding: const EdgeInsets.all(8.0),
      //             child: Column(
      //               crossAxisAlignment: CrossAxisAlignment.start,
      //               children: [
      //                 Text(product.title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      //                 SizedBox(height: 5),
      //                 Row(
      //                   children: [
      //                     Icon(Icons.star, color: Colors.green, size: 18),
      //                     SizedBox(width: 4),
      //                     Text("${product.rating} (${product.reviews} ratings)", style: TextStyle(fontSize: 12, color: Colors.black54)),
      //                     Spacer(),
      //                     Text("\$${product.price}", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
      //                   ],
      //                 ),
      //               ],
      //             ),
      //           ),
      //         ],
      //       ),
      //     );
      //   },
      // ),
          ],
        ),
    )
    );
  }
}
