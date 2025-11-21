import 'package:flutter/material.dart';
import 'package:fooddelivery/Screen/RegistrationPage.dart';
import 'package:fooddelivery/Screen/language_selection_page.dart';
import 'package:fooddelivery/generated/l10n.dart';

class OffersPage extends StatelessWidget {
  final List<Map<String, String>> offers = [
    {
      "image": "assets/cookie.jpg",
      "title": "Made with Love Cookies",
      "subtitle": "Cookies",
      "description": "A combination of chocolate, nuts and vanilla aroma...",
      "discount": "50% Off",
      "color": "Colors.orange.shade100",
    },
    {
      "image": "assets/choco.jpg",
      "title": "A World of Chocolate",
      "subtitle": "Chocolate Cake",
      "description": "Our chocolate cake with soft and delicious layers...",
      "discount": "30% Off",
      "color": "Colors.orange.shade100",
    },
    {
      "image": "assets/fruit-tarts.jpg",
      "title": "Fresh and Delicious Sweets",
      "subtitle": "Fruit Tarts",
      "description":
          "Every bite of our sweets is a combination of unique flavors...",
      "discount": "40% Off",
      "color": "Colors.orange.shade100",
    },
    {
      "image": "assets/donut.jpg",
      "title": "Our Donuts, Love in Every Bite",
      "subtitle": "Delicious Donuts",
      "description": "With beautiful boxes and delicious flavors...",
      "discount": "20% Off",
      "color": "Colors.orange.shade100",
    },
  ];

   OffersPage({super.key});

  @override
   Widget build(BuildContext context) {

   

    return Scaffold(
      // appBar: AppBar(
      //   title: Text("Special Offers", style: TextStyle(color: Colors.white)),
      //   backgroundColor: Color.fromARGB(255, 140, 91, 144),
      // ),
      body: ListView.builder(
        padding: EdgeInsets.all(12),
        itemCount: offers.length, // total no. of offers
        itemBuilder: (context, index) {
          final offer = offers[index]; // pick one offer
          return buildOfferCard(
            image: offer["image"]!,
            title: offer["title"]!,
            subtitle: offer["subtitle"]!,
            description: offer["description"]!,
            discount: offer["discount"]!,
            color: Color.fromARGB(255, 205, 176, 207),
          );
        },
        
      ),
      
     floatingActionButton:SizedBox(
      width:80,
      height:40,
       child: Tooltip(
        message: 'Go for it',
        textStyle: TextStyle(
        color: Colors.white,
        fontSize: 10,
   
  ),
  decoration: BoxDecoration(
    color: const Color.fromARGB(221, 219, 5, 187),
    borderRadius: BorderRadius.circular(8),
  ),
  padding: EdgeInsets.all(8),
  margin: EdgeInsets.symmetric(horizontal: 20),
  waitDuration: Duration(milliseconds: 500),
  showDuration: Duration(seconds: 2),

         child: FloatingActionButton(
          onPressed:(){
            Navigator.push(
              context,
              MaterialPageRoute(builder:(context)=>LanguageSelectionPage()),
            );
          },
          foregroundColor: Colors.white,
          //tooltip: "Go for it",
          backgroundColor: Color.fromARGB(255, 81, 22, 159),
          child:Text("lang"),
         ),
       ),
     ),


    );
  }

  // 🔹 Function to build each offer card
  Widget buildOfferCard({
    required String image,
    required String title,
    required String subtitle,
    required String description,
    required String discount,
    required Color color,
  }) {
    return Card(
       //shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(400)),
      shape: CircleBorder(),
      margin: EdgeInsets.only(bottom: 16),
      color: Color.fromARGB(207, 86, 34, 90),
      shadowColor: Color.fromARGB(217, 31, 21, 172),
      elevation: 20,
      child: Padding(
        padding: const EdgeInsets.only(left: 80),
        child: SizedBox(
                height: 300,
                width: 300,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
          
            children: [
              Container(
                height: 300,
                width: 300,
                padding: EdgeInsets.all(10),
                //margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
          
                  //borderRadius: BorderRadius.circular(100),
                ),
                child: Column(
                  //---
                  children: [
                    // Left Image with rounded corners
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(20),
                        bottomLeft: Radius.circular(20),
                      ),
                      child: Stack(
                        //alignment: Alignment.bottomCenter,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(150),
                            child: Image.asset(
                              image,
                              width: 200,
                              height: 150,
                              fit: BoxFit.cover,
                            ),
                          ),
                          // Discount Badge
                          Positioned(
                            bottom: 15,
                            left: 20,
                            child: Container(
                              height: 60,
                              width: 60,
                              padding: const EdgeInsets.all(8),
                              decoration: const BoxDecoration(
                                color: Color.fromARGB(207, 86, 34, 90),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  discount,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
          
                    // Right Side Text
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              description,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.black,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              title,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,color: Colors.white,
                              ),
                            ),
                            Text(
                              subtitle,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,color: Color.fromARGB(207, 86, 34, 90)
                              ),
                            ),
                            
                            
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Offer Image
              // ClipRRect(
              //   borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
              //   child: Image.asset(
              //     image,
              //     height: 180,
              //     width: double.infinity,
              //     fit: BoxFit.cover,
              //   ),
              // ),
          
              // Offer Details
              // Padding(
              //   padding: const EdgeInsets.all(12),
              //   child: Column(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       Text(title,
              //           style:
              //               TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              //       SizedBox(height: 6),
              //       Text(description,
              //           style: TextStyle(fontSize: 14, color: Colors.grey[600])),
              //       SizedBox(height: 10),
              //       Text(
              //         discount,
              //         style: TextStyle(
              //             fontSize: 16,
              //             color: Color.fromARGB(255, 222, 114, 231),
              //             fontWeight: FontWeight.bold),
              //       ),
              //     ],
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
    
  }
}
