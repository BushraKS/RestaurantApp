import 'package:flutter/material.dart';
import 'package:restaurant_app/core/api_client.dart';
import 'package:restaurant_app/models/restaurant.dart';
import 'dart:async';
import 'package:restaurant_app/widgets/restaurant_card.dart';

class RestaurantListScreen extends StatefulWidget {
  const RestaurantListScreen({super.key});

  @override
  State<RestaurantListScreen> createState() => _RestaurantListScreenState();
}

class _RestaurantListScreenState extends State<RestaurantListScreen> {

  final ApiClient api = ApiClient();
  List<Restaurant> restaurants = [];
  bool isLoading = true;

  final TextEditingController searchController = TextEditingController();

  Timer? debounce;

  @override
  void initState() {
    super.initState();
    fetchRestaurants();
  }

  Future<void> fetchRestaurants({String query = ""}) async{
    try{
      final url =
"https://dev-api.livelongfit.com/api/v2/restaurant/search?lang=en&storeCode=KW&page=1&perPage=20&q=$query&categoryId=&macroCategoryId=&nearBy=&sortBy=1&homeManagementId=&latlng=29.3800453,47.9744896&userId=1f60cddc-ae03-4430-b8d7-deb6bf63846c&calories=&carbs=&proteins=&fats=&isCheat=0";
      final data = await api.post(url, {"categoryId":""});

      final List list = data["data"]["restaurants"]?? [];

      setState(() {
        restaurants = list.map((e) => Restaurant.fromJson(e)).toList();
        isLoading = false;
      });
    }catch(e){
      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Something went wrong")));
    }
  }

  @override
  void dispose() {
    debounce?.cancel();
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Restaurants"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(8),
              child: TextField(
                controller: searchController,
                decoration: InputDecoration(
                  hintText: "Search restaurants...",
                  border: OutlineInputBorder()
                ),
                onChanged: (value){
                  if(debounce?.isActive ?? false){
                    debounce?.cancel();
                  }
        
                  debounce = Timer(Duration(milliseconds: 500), (){
                     setState(() {
                    isLoading = true;
                  });
                  fetchRestaurants(query: value);
                  });
                },
              ),
            ),
            Expanded(
              child: AnimatedSwitcher(
                duration: Duration(milliseconds: 250),
                child: isLoading ? 
                  Center(
                    key: ValueKey("loader"),
                    child: CircularProgressIndicator(),
                  )
                  :restaurants.isEmpty
                    ? Center(
                      key: ValueKey("empty"),
                      child: Text("No restaurants found", style: TextStyle(fontSize: 16),),)
                    : ListView.builder(
                      key: ValueKey("list"),
                      physics: AlwaysScrollableScrollPhysics(),
                    itemCount: restaurants.length,
                    itemBuilder: (context, index){
                      final restaurant = restaurants[index];
                      return RestaurantCard(restaurant: restaurant);
                    }),
              )
              )
          ],
        ),
      )
    );
  }
}