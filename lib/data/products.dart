import '../models/product.dart';

Map<String,List<Product>> categoryProducts={

 'creams' : [
  Product(
    title: "Cream Brulee",
    imageUrl: "assets/creme_brulee.jpg",
    rating: 4.6,
    reviews: 120,
    price: 5.5,
  ),
  Product(
    title: "Custard Tart",
    imageUrl: "assets/custard_tart.jpeg",
    rating: 4.8,
    reviews: 122,
    price: 6.0,
  ),
  Product(
    title: "Bavarian Cream",
    imageUrl: "assets/bavarian_cream.jpg",
    rating: 4.3,
    reviews: 76,
    price: 7.0,
  ),
  Product(
    title: "Boston Cream Pie",
    imageUrl: "assets/b.jpg",
    rating: 4.5,
    reviews: 47,
    price: 3.0,
  ),


],

// You can create other category lists too
 'baked' :[
  Product(
    title: "Apple Pie",
    imageUrl: "assets/apple_pie.jpg",
    rating: 4.7,
    reviews: 67,
    price: 5,
  ),
  Product(
    title: "Bagels",
    imageUrl: "assets/bagles.jpg",
    rating: 4.3,
    reviews: 99,
    price: 7,
  ),
  Product(
    title: "Brownies",
    imageUrl: "assets/brownies.jpg",
    rating: 4.8,
    reviews: 67,
    price: 5,
  ),
  Product(
    title: "Muffins",
    imageUrl: "assets/muffins.jpg",
    rating: 4.6,
    reviews: 85,
    price: 6,
  ),
  Product(
    title: "Croissants",
    imageUrl: "assets/croissants.jpg",
    rating: 4.5,
    reviews: 86,
    price: 7,
  ),
 ],

'frozen':[
  Product(
     title: "Ice Cream",
    imageUrl: "assets/ice-cream.jpg",
    rating: 4.5,
    reviews: 35,
    price: 5,
  ),
 Product(
     title: "Gelato",
    imageUrl: "assets/Gelato.jpg",
    rating: 4.6,
    reviews: 64,
    price: 4,
  ),
  Product(
     title: "Popsicles",
    imageUrl: "assets/popsicles.jpg",
    rating: 4.8,
    reviews: 346,
    price: 2,
  ),
  Product(
     title: "Snow Cones",
    imageUrl: "assets/snowcone.jpg",
    rating: 4.7,
    reviews: 346,
    price: 8,
  ),
  Product(
     title: "Granita",
    imageUrl: "assets/granita.jpg",
    rating: 4.5,
    reviews: 80,
    price: 6,
  ),






],
'fruit':[
 Product(
title: "fruit Tart",
    imageUrl: "assets/fruit-tart.webp",
    rating: 4.2,
    reviews: 457,
    price: 8,
 ),

 Product(
title: "Trifles",
    imageUrl: "assets/trifles.jpeg",
    rating: 4.9,
    reviews: 75,
    price: 9,
 ),
  Product(
title: "Banana Pudding",
    imageUrl: "assets/banana-pudding.jpg",
    rating: 3.5,
    reviews: 74,
    price: 2,
 ),
  Product(
title: "Cheesecake",
    imageUrl: "assets/strawberry-cheesecake.jpg",
    rating: 3.9,
    reviews: 673,
    price: 7.5,
 ),
  Product(
title: "Fig Cake",
    imageUrl: "assets/fig-cake.jpg",
    rating: 4.1,
    reviews: 180,
    price: 7,
 ),






],
'chocoBased':[
 Product(
title: "Chocolate Cake",
    imageUrl: "assets/choco.jpg",
    rating: 4.5,
    reviews: 80,
    price: 6,

 ),

],

};


// popular section
final List<FoodModel> kAllFoods = [
  FoodModel(
    title: "Creme Brulee",
    imageUrl: 'assets/Creme-Brulee-2.jpg',
    rating: 4.5,
    reviews: 105,
    price: 5,
  ),
  FoodModel(
    title: "Baklava",
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/c/c7/Baklava%281%29.png',
    rating: 4.7,
    reviews: 128,
    price: 8,
  ),
  FoodModel(
    title: "Mochi",
    imageUrl:
        'assets/dessert2.webp',
    rating: 4.3,
    reviews: 99,
    price: 4,
  ),
  FoodModel(
    title: "Apple Pie",
    imageUrl:
        'https://i0.wp.com/www.livewellbakeoften.com/wp-content/uploads/2017/08/Mini-Apple-Pies.jpg?resize=1360%2C2040&ssl=1',
    rating: 4.6,
    reviews: 80,
    price: 6,
  ),
];