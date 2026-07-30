import 'package:flutter/material.dart';

class PopulatFoods extends StatelessWidget {
  const PopulatFoods({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(10),
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: 0.80,

      children: const [
        _FoodItem("Hilib Ari", "\$4.00", "4.8", "lib/images/fishbager.jpg"),
        _FoodItem("Burger", "\$3.50", "4.5", "lib/images/chikenbager.png"),
        _FoodItem("Pizza", "\$5.00", "4.7", "lib/images/pizza.png"),
        _FoodItem("Fish Fry", "\$6.00", "4.9", "lib/images/fishbager.jpg"),
        _FoodItem("Chicken", "\$4.50", "4.6", "lib/images/chikenbager.png"),
        _FoodItem("Rice", "\$3.00", "4.3", "lib/images/pizza.png"),
      ],
    );
  }
}

class _FoodItem extends StatelessWidget {
  final String title;
  final String price;
  final String rate;
  final String image;

  const _FoodItem(this.title, this.price, this.rate, this.image);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xffF5F5F5),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🖼 IMAGE
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Image.asset(
              image,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          // 📝 TEXT
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 4),

                Row(
                  children: [
                    const Icon(Icons.star, size: 14, color: Colors.orange),
                    const SizedBox(width: 2),
                    Text(rate),
                    const Spacer(),
                    Text(
                      price,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                const Text(
                  "Sanca resturent",
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
