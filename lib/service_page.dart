import 'package:flutter/material.dart';
import 'details_page.dart';
import 'login_page.dart';

class ServicePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const bgColor = Color(0xFF1F2329);
    const textBoxColor = Color(0x4DB6B6B6);
    const buttonColor = Color(0xFF00C3A0);

    return Scaffold(
      backgroundColor: bgColor,

      // Hamburger
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF1F2329)),
              child: Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),

            // Profile
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profile'),
              onTap: () {},
            ),

            // Logout
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Log Out'),
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => LogInPage()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),

      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Rent-A-Car',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                filled: true,
                fillColor: textBoxColor,
                hintText: 'Search',
                hintStyle: const TextStyle(color: Colors.white70),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 16.0,
                  horizontal: 16.0,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Scrollable Cards
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    CarCard(
                      carName: '2023 Porsche 911 GT3 RS',
                      price: '₱6,800/ day',
                      rating: 5.0,
                      buttonColor: buttonColor,
                      imagePath: 'assets/images/porsche911.jpg',
                      specs:
                          'Engine: 4.0L Naturally Aspirated Flat-6\nPower: 518 hp (386 kW) @ 8,500 rpm\nTop Speed: 296 km/h (184 mph)\nSeats: 2',
                    ),
                    const SizedBox(height: 20),

                    CarCard(
                      carName: '2022 BMW M4 Competition',
                      price: '₱5,500/ day',
                      rating: 4.8,
                      buttonColor: buttonColor,
                      imagePath: 'assets/images/m4.jpg',
                      specs:
                          'Engine: 4.0L Flat-6\nPower: 518 hp\nTop Speed: 296 km/h\nSeats: 2',
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// CarCard Widget
class CarCard extends StatelessWidget {
  final String carName;
  final String price;
  final double rating;
  final Color buttonColor;
  final String imagePath;
  final String specs;

  const CarCard({
    required this.carName,
    required this.price,
    required this.rating,
    required this.buttonColor,
    required this.imagePath,
    required this.specs,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              imagePath,
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  carName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      price,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.yellow, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          rating.toString(),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailsPage(
                            carName: carName,
                            price: price,
                            rating: rating,
                            imagePath: imagePath,
                            specs: specs,
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: buttonColor,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'View Details',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
