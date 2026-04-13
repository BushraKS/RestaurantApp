import 'package:flutter/material.dart';
import 'package:restaurant_app/models/restaurant.dart';
import 'package:restaurant_app/screens/restaurant_detail_screen.dart';

class RestaurantCard extends StatelessWidget {
  final Restaurant restaurant;
  const RestaurantCard({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
     final screenWidth = MediaQuery.of(context).size.width;
     String img = restaurant.image;
    return Card(
        margin: EdgeInsets.symmetric(horizontal: screenWidth*0.05, vertical: screenWidth*0.05),
        shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10)
        ),
        elevation: 3,
        child: Semantics(
          label: "Restaurant ${restaurant.image}",
          child: ListTile(
          leading: img.isNotEmpty?Hero(
          tag: restaurant.id,
          child: ClipRRect(borderRadius: BorderRadius.circular(8),
            child: Image.network(img, width: screenWidth*0.3, height: screenWidth*0.3, fit: BoxFit.cover,)),
                    ): Icon(Icons.image),
                     title: Text(restaurant.name, overflow: TextOverflow.ellipsis,),
                     onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => RestaurantDetailScreen(id: restaurant.id)));
                        },
                  ),
               ),
            );
  }
}