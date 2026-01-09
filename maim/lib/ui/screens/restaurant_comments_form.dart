// YOUR CODE

import 'package:flutter/material.dart';
import '../../models/restaurant.dart';
import '../../models/resturant_comment.dart';

class RestaurantCommentForm extends StatefulWidget {
  final Restaurant restaurant;
  final void Function(RestaurantComment) onSubmit;

  const RestaurantCommentForm({
    super.key,
    required this.restaurant,
    required this.onSubmit,
  });

  @override
  State<RestaurantCommentForm> createState() => _RestaurantCommentFormState();
}

class _RestaurantCommentFormState extends State<RestaurantCommentForm> {
  int selectedStars = 0;
  final TextEditingController feedbackController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "How was your dinner?",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            DropdownButtonFormField<int>(
              initialValue: selectedStars,
              items: List.generate(
                6,
                (i) => DropdownMenuItem(
                  value: i,
                  child: Text(i.toString()),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  selectedStars = value ?? 0;
                });
              },
              decoration: const InputDecoration(labelText: "Stars"),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: feedbackController,
              maxLength: 50,
              decoration: const InputDecoration(
                labelText: "Any feedback?",
                hintText: "Enter your feedback",
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return "Feedback is required";
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  final comment = RestaurantComment(
                    stars: selectedStars,
                    feedback: feedbackController.text.trim(),
                  );
                  widget.onSubmit(comment);
                  Navigator.pop(context);
                }
              },
              child: const Text("Comment"),
            ),
          ],
        ),
      ),
    );
  }
}
