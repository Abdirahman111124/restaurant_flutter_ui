import 'package:flutter/material.dart';

class Categories extends StatelessWidget {
  const Categories({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 95,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: const [
          _CategoryItem("Burger", "🍔"),
          _CategoryItem("Sea Food", "🦀"),
          _CategoryItem("Meat", "🥩"),
          _CategoryItem("Pizza", "🍕"),
          _CategoryItem("Vegetables", "🥦"),
          _CategoryItem("Burger", "🍔"),
          _CategoryItem("Sea Food", "🦀"),
          _CategoryItem("Meat", "🥩"),
          _CategoryItem("Pizza", "🍕"),
          _CategoryItem("Vegetables", "🥦"),
        ],
      ),
    );
  }
}

// Category Item Widget
class _CategoryItem extends StatelessWidget {
  final String name;
  final String emoji;

  const _CategoryItem(this.name, this.emoji);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 9),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(5),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xffD9D9D9),
            ),
            child: CircleAvatar(
              radius: 25,
              backgroundColor: Colors.transparent,
              child: Center(
                child: Text(emoji, style: const TextStyle(fontSize: 24)),
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(name, style: const TextStyle(color: Colors.black)),
        ],
      ),
    );
  }
}
