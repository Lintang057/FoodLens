import 'package:flutter/material.dart';
import 'scan_page.dart';
import 'history_page.dart';
import 'login_page.dart';
import 'recipe_list_page.dart';
import 'favorite_page.dart';
import 'recommendation_page.dart';
import '../widgets/bottom_navbar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  void changePage(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      HomeContent(
        onScanPressed: () => changePage(1),
        onHistoryPressed: () => changePage(2),
      ),
      const ScanPage(),
      const HistoryPage(),
    ];

    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavbar(
        currentIndex: selectedIndex,
        onTap: changePage,
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  final VoidCallback onScanPressed;
  final VoidCallback onHistoryPressed;

  const HomeContent({
    super.key,
    required this.onScanPressed,
    required this.onHistoryPressed,
  });
Widget recipeCard(
  String title,
  IconData icon,
) {
  return Container(
    width: 140,
    margin: const EdgeInsets.only(right: 12),
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: const [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 5,
        ),
      ],
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          size: 55,
          color: const Color.fromARGB(255, 149, 202, 151),
        ),
        const SizedBox(height: 12),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 6),
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.star,
                color: Colors.orange,
                size: 16),
            Icon(Icons.star,
                color: Colors.orange,
                size: 16),
            Icon(Icons.star,
                color: Colors.orange,
                size: 16),
            Icon(Icons.star,
                color: Colors.orange,
                size: 16),
            Icon(Icons.star_half,
                color: Colors.orange,
                size: 16),
          ],
        ),
      ],
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            // HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xff4CAF50),
                    Color(0xff81C784),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          "FoodLens AI",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      IconButton(
                        icon: const Icon(
                          Icons.logout,
                          color: Colors.white,
                        ),
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: const Text("Logout"),
                              content: const Text(
                                "Yakin ingin keluar?",
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  child: const Text("Batal"),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    Navigator.pushAndRemoveUntil(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            const LoginPage(),
                                      ),
                                      (route) => false,
                                    );
                                  },
                                  child: const Text("Logout"),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  Container(
                    width: 120,
                    height: 120,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.restaurant_menu,
                      size: 70,
                      color: Colors.green,
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Temukan Resep dari Bahan yang Kamu Punya",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
              ),
              child: Column(
                children: [
                  InkWell(
                    onTap: onScanPressed,
                    borderRadius:
                        BorderRadius.circular(16),
                    child: Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(16),
                      ),
                      child: const ListTile(
                        contentPadding:
                            EdgeInsets.all(12),
                        leading: CircleAvatar(
                          radius: 25,
                          child: Icon(
                            Icons.camera_alt,
                          ),
                        ),
                        title: Text(
                          "Scan Bahan",
                          style: TextStyle(
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          "Ambil foto bahan makanan",
                        ),
                        trailing:
                            Icon(Icons.arrow_forward),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  InkWell(
                    onTap: onHistoryPressed,
                    borderRadius:
                        BorderRadius.circular(16),
                    child: Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(16),
                      ),
                      child: const ListTile(
                        contentPadding:
                            EdgeInsets.all(12),
                        leading: CircleAvatar(
                          radius: 25,
                          child: Icon(
                            Icons.history,
                          ),
                        ),
                        title: Text(
                          "Riwayat Resep",
                          style: TextStyle(
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          "Lihat hasil scan sebelumnya",
                        ),
                        trailing:
                            Icon(Icons.arrow_forward),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          borderRadius: BorderRadius.circular(15),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const RecipeListPage(),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.orange.shade100,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: const Column(
                              children: [
                                Icon(
                                  Icons.restaurant,
                                  color: Colors.orange,
                                ),
                                SizedBox(height: 8),
                                Text(
                                  "100+",
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text("Resep"),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 15),

                      Expanded(
                        child: InkWell(
                          borderRadius: BorderRadius.circular(15),
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (_) => const AlertDialog(
                                title: Text("AI Detector"),
                                content: Text(
                                  "FoodLens menggunakan Gemini AI "
                                  "untuk mengenali bahan makanan "
                                  "dan menghasilkan rekomendasi resep.",
                                ),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.green.shade100,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: const Column(
                              children: [
                                Icon(
                                  Icons.smart_toy,
                                  color: Colors.green,
                                ),
                                SizedBox(height: 8),
                                Text(
                                  "AI",
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text("Detector"),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),

                  // FAVORIT
                  InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const FavoritePage(),
                        ),
                      );
                    },
                    child: Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const ListTile(
                        contentPadding: EdgeInsets.all(12),
                        leading: CircleAvatar(
                          radius: 25,
                          child: Icon(Icons.favorite),
                        ),
                        title: Text(
                          "Resep Favorit",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          "Resep yang telah disimpan",
                        ),
                        trailing: Icon(Icons.arrow_forward),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // RATING
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.amber.shade100,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Column(
                      children: [
                        Text(
                          "Rating Pengguna",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.star, color: Colors.orange),
                            Icon(Icons.star, color: Colors.orange),
                            Icon(Icons.star, color: Colors.orange),
                            Icon(Icons.star, color: Colors.orange),
                            Icon(Icons.star_half, color: Colors.orange),
                          ],
                        ),
                        SizedBox(height: 8),
                        Text(
                          "4.8 / 5.0",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Rekomendasi Hari Ini",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  SizedBox(
                    height: 170,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [

                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const RecommendationPage(),
                              ),
                            );
                          },
                          child: recipeCard(
                            "Nasi Goreng",
                            Icons.rice_bowl,
                          ),
                        ),

                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const RecommendationPage(),
                              ),
                            );
                          },
                          child: recipeCard(
                            "Mie Goreng",
                            Icons.ramen_dining,
                          ),
                        ),

                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const RecommendationPage(),
                              ),
                            );
                          },
                          child: recipeCard(
                            "Ayam Kecap",
                            Icons.set_meal,
                          ),
                        ),

                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const RecommendationPage(),
                              ),
                            );
                          },
                          child: recipeCard(
                            "Sop Ayam",
                            Icons.soup_kitchen,
                          ),
                        ),

                      ],
                    ),
                  ),

                  const SizedBox(height: 25),
                  const SizedBox(height: 30),
               
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}