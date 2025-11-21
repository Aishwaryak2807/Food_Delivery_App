import 'package:flutter/material.dart';
import 'package:fooddelivery/Common/theme.dart';
import 'package:fooddelivery/Screen/CategoryPage.dart';
import 'package:fooddelivery/Screen/RegistrationPage.dart';
import 'package:fooddelivery/Screen/offersPage.dart';
import 'package:fooddelivery/Screen/items_page.dart';
import 'package:fooddelivery/widgets/customAppBar.dart';
import '../data/products.dart';
import '../models/product.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:http/http.dart' as http;
import '../models/items.dart';
import '../data/api_service.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart' as geocoding;
import 'package:fooddelivery/generated/l10n.dart';



class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // for search bar
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _locationTextController = TextEditingController();

  // for bottom navigation
  int _currentIndex = 0;
  late List<Widget> _pages; // bottom navigation
  late List<FoodModel> _foods; // currently displayed list
  late List<FoodModel> _originalFoods; //for reset
  String? _activeFilter; //top rated or lowest price
  String _displayLocation = "Current Location";
  bool _isFetchingLocation = false;

  
  @override
  void initState() {
    super.initState();
    _originalFoods = List<FoodModel>.of(kAllFoods);
    _foods = List<FoodModel>.of(kAllFoods);
    _initLocation();
  }

  Future<void> _initLocation() async {
    await _handleGetCurrentLocation(updateTextIfEmpty: true);
   }

   Future<bool> _ensureLocationPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever) {
      return false;
    }
    return permission == LocationPermission.always || permission == LocationPermission.whileInUse;
   }

   Future<void> _handleGetCurrentLocation({bool updateTextIfEmpty = false}) async {
    if (_isFetchingLocation) return;
    setState(() {
      _isFetchingLocation = true;
    });
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Location services are disabled.')),
          );
        }
        return;
      }
      final hasPermission = await _ensureLocationPermission();
      if (!hasPermission) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Location permission denied.')),
          );
        }
        return;
      }
      // get the device position
      final Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);

      String locationText = '';
      try {
        // reverse- geocode using OS
        final placemarks = await geocoding.placemarkFromCoordinates(
          position.latitude,
          position.longitude,
          localeIdentifier: 'en',
        );
     // 4. Dump every placemark to console for debugging
      for (int i = 0; i < placemarks.length; i++) {
        final pm = placemarks[i];
        debugPrint('Placemark #$i => '
            'name=${pm.name}, street=${pm.street}, thoroughfare=${pm.thoroughfare}, '
            'subThoroughfare=${pm.subThoroughfare}, subLocality=${pm.subLocality}, '
            'locality=${pm.locality}, subAdministrativeArea=${pm.subAdministrativeArea}, '
            'administrativeArea=${pm.administrativeArea}, postalCode=${pm.postalCode}, '
            'country=${pm.country}');
      }

        if (placemarks.isNotEmpty) {
          // Pick the most informative placemark (max non-empty fields)
          geocoding.Placemark best = placemarks.first;
          int bestScore = _placemarkScore(best);
          for (final pm in placemarks) {
            final score = _placemarkScore(pm);
            if (score > bestScore) {
              best = pm;
              bestScore = score;
            }
          }
          locationText = _formatPlacemark(best);
        }
        else{
          debugPrint('No placemarks found,fallback to lat/lng');
        }
      } catch (e) {
        debugPrint('Reverse geocoding failed: $e');
      }
      // Fallback to coordinates if no readable address found
      // locationText = locationText.isNotEmpty
      //     ? locationText
      //     : '${position.latitude.toStringAsFixed(5)}, ${position.longitude.toStringAsFixed(5)}';
      if (locationText.isEmpty) {
      locationText = '${position.latitude.toStringAsFixed(5)}, ${position.longitude.toStringAsFixed(5)}';
    }
      
      
      // update UI

      if (mounted) {
        setState(() {
          if (_displayLocation == "Current Location" || updateTextIfEmpty) {
            _displayLocation = locationText;
          }
          _locationTextController.text = locationText;
        });
      }
      } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to get location: $e')),
        );
      }
      } finally {
      if (mounted) {
        setState(() {
          _isFetchingLocation = false;
        });
      }
      }
      }

           void _openLocationSelector() {
    _locationTextController.text = _displayLocation == "Current Location" ? '' : _displayLocation;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Set delivery location', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 12),
              TextField(
                controller: _locationTextController,
                decoration: InputDecoration(
                  hintText: 'Enter address or landmark',
                  prefixIcon: Icon(Icons.location_on_outlined),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _applyManualLocation(),
              ),
              SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _isFetchingLocation ? null : () async {
                        await _handleGetCurrentLocation(updateTextIfEmpty: true);
                      },
                      icon: Icon(Icons.my_location),
                      label: Text(_isFetchingLocation ? 'Locating...' : 'Use current location'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromARGB(255, 140, 91, 144),
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: _applyManualLocation,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[200],
                      foregroundColor: Colors.black,
                    ),
                    child: Text('Apply'),
                  )
                ],
              ),
              SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  void _applyManualLocation() {
    final text = _locationTextController.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        _displayLocation = text;
      });
      Navigator.of(context).maybePop();
    }
  }

  int _placemarkScore(geocoding.Placemark p) {
    int score = 0;
    void add(String? v) {
      if (v != null && v.trim().isNotEmpty) score++;
    }
    add(p.name);
    add(p.street);
    add(p.thoroughfare);
    add(p.subThoroughfare);
    add(p.subLocality);
    add(p.locality);
    add(p.subAdministrativeArea);
    add(p.administrativeArea);
    add(p.postalCode);
    add(p.country);
    return score;
  }

  String _formatPlacemark(geocoding.Placemark p) {
    final parts = <String>[
      if ((p.street ?? '').trim().isNotEmpty) (p.street ?? '').trim(),
      if ((p.thoroughfare ?? '').trim().isNotEmpty) (p.thoroughfare ?? '').trim(),
      if ((p.subLocality ?? '').trim().isNotEmpty) (p.subLocality ?? '').trim(),
      if ((p.locality ?? '').trim().isNotEmpty) (p.locality ?? '').trim(),
      if ((p.subAdministrativeArea ?? '').trim().isNotEmpty) (p.subAdministrativeArea ?? '').trim(),
      if ((p.administrativeArea ?? '').trim().isNotEmpty) (p.administrativeArea ?? '').trim(),
      if ((p.postalCode ?? '').trim().isNotEmpty) (p.postalCode ?? '').trim(),
      if ((p.country ?? '').trim().isNotEmpty) (p.country ?? '').trim(),
    ];
    return parts.where((e) => e.isNotEmpty).toList().join(', ');
  }

  void _openFilter() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(16),
          height: 260,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Choose Filter",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              ListTile(
                leading: Icon(Icons.star),
                title: Text("Top Rated"),
                onTap: () {
                  setState(() {
                    _foods = List<FoodModel>.of(_originalFoods)
                      ..sort((a, b) => b.rating.compareTo(a.rating));
                    _activeFilter = "Top Rated";
                  });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.attach_money),
                title: Text("Lowest Price"),
                onTap: () {
                  setState(() {
                    _foods = List<FoodModel>.of(_originalFoods)
                      ..sort((a, b) => a.price.compareTo(b.price));
                    _activeFilter = "Lowest Price";
                  });
                  Navigator.pop(context);
                },
              ),
              const Divider(),
              ListTile(
                leading: Icon(Icons.clear),
                title: Text("Clear Filter"),
                onTap: () {
                  setState(() {
                    _foods = List<FoodModel>.of(_originalFoods);
                    _activeFilter = null;
                  });
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }
  // Method to search food

  void _filterFoods(String query) {
    final results = _originalFoods.where((food) {
      return food.title.toLowerCase().contains(query.toLowerCase());
    }).toList();

    setState(() {
      _foods = results;
    });
  }

  // Helper method inside the class
  Widget buildBanner(
    String path, {
    double? height,
    double? width,
    BoxFit fit = BoxFit.cover, // default fit

    BorderRadius borderRadius = const BorderRadius.only(
      topLeft: Radius.circular(20),
      topRight: Radius.circular(20),
    ),

    //double borderRadius.all(12),
    // default rounded corner
  }) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: path.startsWith('http')
          ? Image.network(path, fit: fit, height: height, width: width)
          : Image.asset(path, fit: fit, height: height, width: width),
    );
  }

  // Home Screen content
  Widget _homeContent() {
    return SingleChildScrollView(
      // scrollable body
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(5),
                    height: 45,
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
                        onChanged: (value) {
                          _filterFoods(value);
                        },
                      ),
                    ),
                  ),
                ),

                // Icon(Icons.filter_center_focus),
                IconButton(
                  onPressed: _openFilter,
                  icon: Image.asset(
                    'assets/filter.png',
                    height: 24,
                    width: 24,
                    color: Color.fromARGB(194, 11, 201, 109),
                  ),
                ),
              ],
            ),
            // Cards
            SizedBox(height: 20),
            Text(
              "Category",
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: const Color.fromARGB(255, 114, 20, 197),
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            SizedBox(
              height: 115,
              child: ListView.builder(
                //shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                //physics:NeverScrollableScrollPhysics(), gets scrolled
                itemCount: listCards.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      if (listCards[index].title == "Offers") {
                        Navigator.push(
                          context,

                          MaterialPageRoute(builder: (context) => OffersPage()),
                        );
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CategoryPage(
                              categoryName: listCards[index].title,
                            ),
                          ),
                        );
                      }
                    },
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.all(10),
                          margin: EdgeInsets.only(
                            top: 5,
                            bottom: 2,
                            right: 5,
                            left: 3,
                          ),
                          height: 70,
                          width: 70,
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 205, 176, 207),
                            borderRadius: BorderRadius.circular(15),
                          ),

                          child: Image.asset(listCards[index].imageUrl),
                        ),

                        Text(
                          listCards[index].title,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            Text(
              "Popular",
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: const Color.fromARGB(255, 114, 20, 197),
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Container(
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 205, 176, 207),
                  borderRadius: BorderRadius.circular(10),
                ),
                height: 400,
                width: double.infinity,
                padding: EdgeInsets.all(10),

                child: _foods.isEmpty
                    ? Center(child: Text("No foods found"))
                    : ListView.builder(
                        shrinkWrap: true,

                        itemCount: _foods.length,
                        itemBuilder: (context, index) {
                          final food = _foods[index];
                          return Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            elevation: 4,
                            margin: EdgeInsets.symmetric(
                              vertical: 6,
                              horizontal: 3,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                buildBanner(
                                  food.imageUrl,
                                  height: 150,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        food.title,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                      SizedBox(height: 5),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.star,
                                            color: Colors.green,
                                            size: 18,
                                          ),
                                          SizedBox(width: 4),
                                          Text(
                                            "${food.rating.toStringAsFixed(1)} (${food.reviews} ratings)",
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.black54,
                                            ),
                                          ),
                                          Spacer(),
                                          Text(
                                            "\$${food.price.toStringAsFixed(0)}",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ),
          
          ],
        ),
      ),
      
    );
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     // backgroundColor: Colors.white,
      // appBar: AppBar(
      //  // backgroundColor: Color.fromARGB(255, 91, 141, 144), //-- from AppTheme
          
      //   title: Column(
      //     crossAxisAlignment: CrossAxisAlignment.start,
      //     children: [
      //       Text(
      //         "Delivering to",
      //         style: Theme.of(context).textTheme.titleSmall?.copyWith(
      //           color: Color.fromARGB(255, 255, 255, 255),
      //           fontSize: 12,
      //         ),
      //       ),
      //       InkWell(
      //         // GestureDetector( InkWell - for clickable widget
      //         onTap: _openLocationSelector,
              
      //           child: Row(
      //             mainAxisSize: MainAxisSize
      //                 .min, // prevents full row selection while clicking
      //             children: [
      //               Expanded(
      //                 child: Text(
      //                   _displayLocation,
      //                   style: Theme.of(context).textTheme.titleSmall?.copyWith(
      //                     color: Colors.white,
      //                     fontWeight: FontWeight.bold,
      //                     fontSize: 16,
      //                   ),
      //                 ),
      //               ),
      //               Icon(
      //                 Icons.keyboard_arrow_down,
      //                 color: Colors.white,
      //                 size: 30,
      //               ), //required property
      //             ],
      //           ),
              
      //       ),
      //     ],
      //   ),
      //   // actions: [
      //   //   Icon(Icons.import_contacts, color: Colors.blue),
      //   //   SizedBox(width: 10),
      //   //   Icon(Icons.import_contacts),
      //   // ],
      // ),
      appBar: [
    // Home → Delivering to
    CustomAppBar(
      showLocation: true,
      location: _displayLocation,
      onLocationTap: _openLocationSelector,
      backgroundColor: AppTheme.appBarColor,
    ),

    // Offers → simple title
    CustomAppBar(
      title: S.of(context).specialOffers,
     backgroundColor: AppTheme.appBarColor,
    ),

    // Register → simple title
    CustomAppBar(
      title: "Register",
      backgroundColor: AppTheme.appBarColor,
    ),

    // Explore → Delivering to
    CustomAppBar(
      showLocation: true,
      location: _displayLocation,
      onLocationTap: _openLocationSelector,
      backgroundColor: AppTheme.appBarColor,
    ),
  ][_currentIndex],
      body: IndexedStack(
        index: _currentIndex,
        children: [_homeContent(), OffersPage(), RegistrationPage(), ItemsPage()],// class names of respective page
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, 
        currentIndex: _currentIndex,
        backgroundColor: Color.fromARGB(255, 205, 176, 207),
        selectedIconTheme:IconThemeData(color:Colors.white),
        unselectedItemColor: Colors.black,
        
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_offer),
            label: "Offers",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Register"),
          BottomNavigationBarItem(icon: Icon(Icons.store),label: "Explore"),
        ],
      ),
    );
  }
}

// Models and data should be outside the class

// SingleChildScrollView(
//   // scrollable body
//   child: Padding(
//     padding: const EdgeInsets.all(8.0),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             Expanded(
//               child: Container(
//                 margin: EdgeInsets.all(5),
//                 height: 45,
//                 padding: EdgeInsets.only(
//                   left: 5,
//                 ), //-- used height so that ripple effect appears completely
//                 decoration: BoxDecoration(
//                   color: Colors.grey[300],
//                   borderRadius: BorderRadius.circular(20),
//                 ),

//                 child: Material(
//                   // grey color used--ripple doesn't show, so making color transparent by material widget
//                   color: Colors.transparent,
//                   //borderRadius: BorderRadius.circular(20),
//                   child: InkWell(
//                     //for ripple effect
//                     borderRadius: BorderRadius.circular(20),
//                     onTap: () {},
//                     child: Row(
//                       children: [
//                         Icon(Icons.search), //can give icons
//                         SizedBox(width: 10), // adds space
//                         Text(
//                           "Search Foods",
//                           style: TextStyle(color: Colors.black45),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),

//             // Icon(Icons.filter_center_focus),
//             IconButton(
//               onPressed:_openFilter,

//               icon: Image.asset(
//                 'assets/filter.png',
//                 height: 24,
//                 width: 24,
//                 color: Color.fromARGB(194, 11, 201, 109),
//               ),
//             ),
//           ],
//         ),
//         // Cards
//         SizedBox(height: 20),
//         Text(
//           "Category",
//           style: Theme.of(context).textTheme.titleSmall?.copyWith(
//             color: const Color.fromARGB(255, 114, 20, 197),
//             fontWeight: FontWeight.bold,
//             fontSize: 16,
//           ),
//         ),
//         Container(
//           height: 115,
//           child: ListView.builder(
//             shrinkWrap: true,
//             scrollDirection: Axis.horizontal,
//             //physics:NeverScrollableScrollPhysics(), gets scrolled
//             itemCount: listCards.length,
//             itemBuilder: (context, index) {
//               return InkWell(
//                 onTap:() {
//                   if(listCards[index].title=="Offers")
//                   {
//                     Navigator.push(
//                       context,

//                        MaterialPageRoute(builder: (context) =>OffersPage(),

//                       )

//                     );

//                   }
//                   else{
//                     Navigator.push(context,
//                     MaterialPageRoute(
//                       builder: (context)=>CategoryPage(
//                         categoryName:listCards[index].title,),),);
//                   }
//                 },
//                 child: Column(
//                   children: [
//                     Container(
//                       padding: EdgeInsets.all(10),
//                       margin: EdgeInsets.only(
//                         top: 5,
//                         bottom: 2,
//                         right: 5,
//                         left: 3,
//                       ),
//                       height: 70,
//                       width: 70,
//                       decoration: BoxDecoration(
//                         color: const Color.fromARGB(255, 205, 176, 207),
//                         borderRadius: BorderRadius.circular(15),
//                       ),

//                       child: Image.asset(listCards[index].imageUrl),
//                     ),

//                     Text(
//                       listCards[index].title,
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 12,
//                       ),
//                     ),
//                   ],
//                 ),
//               );
//             },
//           ),
//         ),

//         Text(
//           "Popular",
//           style: Theme.of(context).textTheme.titleSmall?.copyWith(
//             color: const Color.fromARGB(255, 114, 20, 197),
//             fontWeight: FontWeight.bold,
//             fontSize: 16,
//           ),
//         ),

//----------------------------------------------------------------

// SingleChildScrollView(
//   scrollDirection: Axis.vertical,
//   child: Container(
//     decoration: BoxDecoration(
//       color: Color.fromARGB(255, 205, 176, 207),
//       borderRadius: BorderRadius.circular(10),
//     ),
//     height: 400,
//     width: double.infinity,
//     padding: EdgeInsets.all(10),
//     child: ListView(
//       children: [

//         Container(
//           decoration: BoxDecoration(color: Colors.white,
//           borderRadius:BorderRadius.circular(20),),
//           padding:EdgeInsets.all(10),

//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,

//             children: [
//               Container(
//                 // like card without card
//                 height: 150,
//                 //margin: EdgeInsets.all(5),
//                   decoration: BoxDecoration(
//                   borderRadius: BorderRadius.only(
//                     topLeft: Radius.circular(20),
//                     topRight: Radius.circular(20),
//                   ),
//                   image: DecorationImage(
//                     image: NetworkImage(
//                       bannerList[2],
//                     ), // if from local image:DecorationImage(image:AssetImage(''))
//                     fit: BoxFit.cover,
//                   ),
//                 ),

//               ),

//              Text("Mochi",style: TextStyle(fontWeight:FontWeight.bold,fontSize:16),),
//           SizedBox(height: 5),
//            Row(
//                         children: [
//                           Icon(
//                             Icons.star,
//                             color: Colors.green,
//                             size: 18,
//                           ),
//                           Icon(
//                             Icons.star,
//                             color: Colors.green,
//                             size: 18,
//                           ),
//                           Icon(
//                             Icons.star,
//                             color: Colors.green,
//                             size: 18,
//                           ),
//                           Icon(
//                             Icons.star,
//                             color: Colors.green,
//                             size: 18,
//                           ),
//                           Icon(
//                             Icons.star_half,
//                             color: Colors.green,
//                             size: 18,
//                           ),
//                           SizedBox(width: 4),
//                           Text(
//                             "4.5 (105 ratings)",
//                             style: TextStyle(
//                               fontSize: 12,
//                               color: Colors.black54,
//                             ),
//                           ),
//                           Spacer(),
//                           Text(
//                             "\$5",
//                             style: TextStyle(
//                               fontWeight: FontWeight.bold,
//                               fontSize: 14,
//                             ),
//                           ),
//                         ],
//                       ),
//                       ],
//           ),
//         ),

//        SizedBox(height:10),

//         Card(
//           // card 1
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(20),
//           ),
//           elevation: 4, // adds shadow
//           margin: EdgeInsets.all(3),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               buildBanner(
//                 bannerList[0],
//                 height: 150,

//                 width: double.infinity,
//                 fit: BoxFit.cover,
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "Creme Brulee",
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                       ),
//                     ),
//                     SizedBox(height: 5),
//                     Row(
//                       children: [
//                         Icon(
//                           Icons.star,
//                           color: Colors.green,
//                           size: 18,
//                         ),
//                         Icon(
//                           Icons.star,
//                           color: Colors.green,
//                           size: 18,
//                         ),
//                         Icon(
//                           Icons.star,
//                           color: Colors.green,
//                           size: 18,
//                         ),
//                         Icon(
//                           Icons.star,
//                           color: Colors.green,
//                           size: 18,
//                         ),
//                         Icon(
//                           Icons.star_half,
//                           color: Colors.green,
//                           size: 18,
//                         ),
//                         SizedBox(width: 4),
//                         Text(
//                           "4.5 (105 ratings)",
//                           style: TextStyle(
//                             fontSize: 12,
//                             color: Colors.black54,
//                           ),
//                         ),
//                         Spacer(),
//                         Text(
//                           "\$5",
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 14,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//         SizedBox(height: 10),

//         Card(
//           // card 2
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(20),
//           ),
//           elevation: 4, // adds shadow
//           margin: EdgeInsets.all(3),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               buildBanner(
//                 bannerList[1],
//                 height: 150,
//                 width: double.infinity,
//                 fit: BoxFit.cover,
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "Bakalava",
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                       ),
//                     ),
//                     SizedBox(height: 5),
//                     Row(
//                       children: [
//                         Icon(
//                           Icons.star,
//                           color: Colors.green,
//                           size: 18,
//                         ),
//                         Icon(
//                           Icons.star,
//                           color: Colors.green,
//                           size: 18,
//                         ),
//                         Icon(
//                           Icons.star,
//                           color: Colors.green,
//                           size: 18,
//                         ),
//                         Icon(
//                           Icons.star,
//                           color: Colors.green,
//                           size: 18,
//                         ),
//                         Icon(
//                           Icons.star_half,
//                           color: Colors.green,
//                           size: 18,
//                         ),
//                         SizedBox(width: 4),
//                         Text(
//                           "4.5 (128 ratings)",
//                           style: TextStyle(
//                             fontSize: 12,
//                             color: Colors.black54,
//                           ),
//                         ),
//                         Spacer(),
//                         Text(
//                           "\$8",
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 14,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//         SizedBox(height: 10),

//         Card(
//           // card 2
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(20),
//           ),
//           elevation: 4, // adds shadow
//           margin: EdgeInsets.all(3),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               buildBanner(
//                 bannerList[3],
//                 height: 150,
//                 width: double.infinity,
//                 fit: BoxFit.cover,
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "Apple Pie",
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                       ),
//                     ),
//                     SizedBox(height: 5),
//                     Row(
//                       children: [
//                         Icon(
//                           Icons.star,
//                           color: Colors.green,
//                           size: 18,
//                         ),
//                         Icon(
//                           Icons.star,
//                           color: Colors.green,
//                           size: 18,
//                         ),
//                         Icon(
//                           Icons.star,
//                           color: Colors.green,
//                           size: 18,
//                         ),
//                         Icon(
//                           Icons.star,
//                           color: Colors.green,
//                           size: 18,
//                         ),
//                         Icon(
//                           Icons.star_half,
//                           color: Colors.green,
//                           size: 18,
//                         ),
//                         SizedBox(width: 4),
//                         Text(
//                           "4.5 (128 ratings)",
//                           style: TextStyle(
//                             fontSize: 12,
//                             color: Colors.black54,
//                           ),
//                         ),
//                         Spacer(),
//                         Text(
//                           "\$8",
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 14,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     ),
//   ),
// ),

// //-----------------------------------------------------------------------
// SingleChildScrollView
// (

//                 scrollDirection: Axis.vertical,
//                child: Container(
//                   decoration: BoxDecoration(
//                    color: Color.fromARGB(255, 205, 176, 207),
//                    borderRadius: BorderRadius.circular(10),
//                  ),
//                 height: 400,
//                 width: double.infinity,
//                 padding: EdgeInsets.all(10),
//   child: ListView.builder(

//     shrinkWrap: true,
//     //physics: NeverScrollableScrollPhysics(),
//     itemCount: _foods.length,
//     itemBuilder: (context, index) {
//       final food = _foods[index];
//       return SingleChildScrollView
//       (

//           scrollDirection: Axis.vertical,
//         child: Card(
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//           elevation: 4,
//           margin: EdgeInsets.symmetric(vertical: 6, horizontal: 3),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               buildBanner(
//                 food.imageUrl,
//                 height: 150,
//                 width: double.infinity,
//                 fit: BoxFit.cover,
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(food.title,
//                         style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//                     SizedBox(height: 5),
//                     Row(
//                       children: [
//                         Icon(Icons.star, color: Colors.green, size: 18),
//                         SizedBox(width: 4),
//                         Text(
//                           "${food.rating.toStringAsFixed(1)} (${food.reviews} ratings)",
//                           style: TextStyle(fontSize: 12, color: Colors.black54),
//                         ),
//                         Spacer(),
//                         Text(
//                           "\$${food.price.toStringAsFixed(0)}",
//                           style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       );
//     },
//   ),
//                ),
// ),
//--------------------------------------------

// void _openFilter(BuildContext context) {
//   showModalBottomSheet(
//     context: context,
//     builder: (context) {
//       return Container(
//         padding: EdgeInsets.all(16),
//         height: 200,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text("Choose Filter",
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//             ListTile(
//               leading: Icon(Icons.star),
//               title: Text("Top Rated"),
//               onTap: () {
//                 print("Top Rated filter applied!");
//                 Navigator.pop(context);
//               },
//             ),
//             ListTile(
//               leading: Icon(Icons.attach_money),
//               title: Text("Lowest Price"),
//               onTap: () {
//                 print("Lowest Price filter applied!");
//                 Navigator.pop(context);
//               },
//             ),
//           ],
//         ),
//       );
//     },
//   );
// }

class CategoryModel {
  String imageUrl;
  String title;
  CategoryModel({required this.imageUrl, required this.title});
}

List<CategoryModel> listCards = [
  CategoryModel(imageUrl: 'assets/offer.png', title: 'Offers'),
  CategoryModel(imageUrl: 'assets/creamsCustards.png', title: 'Creams'),
  CategoryModel(imageUrl: 'assets/baked.png', title: 'Baked'),
  CategoryModel(imageUrl: 'assets/frozenDessert.png', title: 'Frozen'),
  CategoryModel(imageUrl: 'assets/fruitBased.png', title: 'Fruit tart'),

  CategoryModel(imageUrl: 'assets/chocholateBased.png', title: 'Choco'),
];
// final List<String> bannerList = [
//   'assets/Creme-Brulee-2.jpg', // crème brûlée
//   'https://upload.wikimedia.org/wikipedia/commons/c/c7/Baklava%281%29.png',
//   'https://soranews24.com/wp-content/uploads/sites/3/2015/09/manju-1.jpg',
//   'https://img-global.cpcdn.com/recipes/dc13e97b318acdea/680x781cq80/european-style-woven-apple-pie-recipe-main-photo.jpg',
// ];



// 
  // class FoodCard extends StatelessWidget {
  // final String imagePath;
  // final String title;
  // final double rating;
  // final int reviews;
  // final double price;

  // const FoodCard({
  //   super.key,
  //   required this.imagePath,
  //   required this.title,
  //   required this.rating,
  //   required this.reviews,
  //   required this.price,
  // });
  // }
//   itemBuilder: (context, index) {
//   return InkWell(
//     onTap: () {
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => CategoryPage(category: listCards[index]),
//         ),
//       );
//     },
//     child: Column(
//       children: [
//         Container(
//           padding: EdgeInsets.all(10),
//           margin: EdgeInsets.only(top: 5, bottom: 2, right: 5, left: 3),
//           height: 70,
//           width: 70,
//           decoration: BoxDecoration(
//             color: const Color.fromARGB(255, 205, 176, 207),
//             borderRadius: BorderRadius.circular(15),
//           ),
//           child: Image.asset(listCards[index].imageUrl),
//         ),
//         Text(
//           listCards[index].title,
//           style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
//         ),
//       ],
//     ),
//   );
// }


