import 'package:flutter/material.dart';
import 'package:maim/ui/widgets/chip/stars_chip.dart';
import '../../models/restaurant.dart';
import '../theme.dart';
import '../widgets/chip/restaurant_type_chip.dart';
import 'restaurant_comments_view.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool isCheckShowKhmer = false;

  @override
  Widget build(BuildContext context) {
    final filteredRestaurants = isCheckShowKhmer
        ? widget.restaurants
              .where((r) => r.type.name.toLowerCase() == "khmer")
              .toList()
        : widget.restaurants;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),
      body: Column(
        children: [
          Row(
            children: [
              Checkbox(
                value: isCheckShowKhmer,
                onChanged: (bool? value) {
                  setState(() {
                    isCheckShowKhmer = value ?? false;
                  });
                },
              ),
              const Text("Show only Khmer restaurants"),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredRestaurants.length,
              itemBuilder: (context, index) {
                final restaurant = filteredRestaurants[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    title: Text(restaurant.name),
                    subtitle: Row(
                      children: [
                        StarsChip(),
                        const SizedBox(width: 8),
                        RestaurantTypeChip(type: restaurant.type,)
                      ],
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RestaurantDetailView(restaurant: restaurant),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}