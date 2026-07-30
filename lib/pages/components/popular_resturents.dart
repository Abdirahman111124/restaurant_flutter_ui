import 'package:flutter/material.dart';
import 'details_page.dart';

class PopularResturents extends StatelessWidget {
  const PopularResturents({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 10),
        children: [
          popularResturents(
            context,
            "Beef Spicy Burger",
            "\$5.00",
            "\$10.00",
            "50% Off",
            "lib/images/chikenbager.png",
          ),
          popularResturents(
            context,
            "Beef Spicy Burger",
            "\$5.00",
            "\$10.00",
            "50% Off",
            "lib/images/fishbager.jpg",
          ),
          popularResturents(
            context,
            "Rice and Meat",
            "\$5.00",
            "\$10.00",
            "50% Off",
            "lib/images/bariis.jpg",
          ),
          popularResturents(
            context,
            "Hilib Ari",
            "\$5.00",
            "\$10.00",
            "50% Off",
            "lib/images/hilib.jpg",
          ),
          popularResturents(
            context,
            "Malaay Saafi",
            "\$5.00",
            "\$10.00",
            "50% Off",
            "lib/images/malay.jpg",
          ),
        ],
      ),
    );
  }

  Widget popularResturents(
    BuildContext context,
    String title,
    String price,
    String oldPrice,
    String discount,
    String image,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(25),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                DetailsPage(title: title, image: image, price: price),
          ),
        );
      },
      child: Container(
        width: 260,
        margin: const EdgeInsets.only(right: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: const [
            BoxShadow(
              color: Color(0xff757575),
              blurRadius: 1,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Hero(
                  tag: image,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(25),
                      topRight: Radius.circular(25),
                    ),
                    child: Image.asset(
                      image,
                      height: 150,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  left: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      discount,
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
                const Positioned(
                  top: 10,
                  right: 10,
                  child: Icon(Icons.favorite_border, color: Colors.white),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Text(
                        oldPrice,
                        style: const TextStyle(
                          decoration: TextDecoration.lineThrough,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        price,
                        style: const TextStyle(
                          color: Color(0xffED5802),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xffED5802),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          "Add",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
