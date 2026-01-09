import 'restaurant_type.dart';
import 'resturant_comment.dart';

class Restaurant {
  final String name;
  final String address;
  final RestaurantType type;
  final List<RestaurantComment> comments;

  Restaurant(
     {
    required this.name,
    required this.address,
    required this.type, 
    required this.comments
  });

  double get averageRate {
    if (comments.isEmpty) return 0.0;
    final total = comments.fold<int>(0, (sum, c) => sum + c.stars);
    return total / comments.length;
  }

  void addComment(RestaurantComment comment) {
    comments.add(comment);
  }
}
