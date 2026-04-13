import 'package:flutter/material.dart';
import 'package:restaurant_app/core/api_client.dart';
import 'package:restaurant_app/models/restaurant_detail.dart';

class RestaurantDetailScreen extends StatefulWidget {
  final int id;

  const RestaurantDetailScreen({super.key, required this.id});

  @override
  State<RestaurantDetailScreen> createState() =>
      _RestaurantDetailScreenState();
}

class _RestaurantDetailScreenState extends State<RestaurantDetailScreen> {
  final ApiClient api = ApiClient();

  RestaurantDetail? restaurant;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchDetail();
  }

  Future<void> fetchDetail() async {
    try {
      final url =
          "https://dev-api.livelongfit.com/api/v2/restaurant/details?lang=en&storeCode=KW&curren cyCode=KD&restaurantId=${widget.id}&userId=1f60cddc-ae03-4430-b8d7-deb6bf63846c&latlng= 29.3800453,47.9744896";

      final response = await api.get(url);

      final data = response["data"];

      setState(() {
        restaurant = RestaurantDetail.fromJson(data);
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to load details")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final img = restaurant?.image ?? "";
    final name = restaurant?.name ?? "No name";
    final desc = restaurant?.description ?? "No description provided";
    return Scaffold(
      appBar: AppBar(
        title: Text(restaurant?.name ?? "Loading"),
      ),
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 10),
        child: AnimatedSwitcher(
          duration: Duration(milliseconds: 250),
          child: isLoading
              ? const Center(key: ValueKey("loader"), child: CircularProgressIndicator(), )
              : restaurant == null
                  ? const Center(key: ValueKey("empty"),child: Text("No data found"))
                  : SingleChildScrollView(
                    key: ValueKey("detail"),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Hero(
                            tag: restaurant!.id,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: img.isNotEmpty?Image.network(
                                img,
                                width: double.infinity,
                                height: screenHeight * 0.3,
                                fit: BoxFit.cover,
                              ):Image.asset("assets/images/placeholder.jpg"),
                            ),
                          ),
          
                          const SizedBox(height: 5),
          
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Text(
                             name,
                              style: TextStyle(
                                fontSize: screenWidth * 0.06,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
          
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              textAlign: TextAlign.justify,
                              desc,
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    ),
        ),
      ),
    );
  }
}