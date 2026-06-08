import 'package:flutter/material.dart';

class RecommendationPage extends StatefulWidget {
  const RecommendationPage({super.key});

  @override
  State<RecommendationPage> createState() =>
      _RecommendationPageState();
}

class _RecommendationPageState
    extends State<RecommendationPage> {
  final List<Map<String, dynamic>> recipes = [
    {
      "name": "Nasi Goreng",
      "rating": 4.9,
      "favorite": false,
      "desc":
          "Nasi goreng sederhana dengan telur dan kecap."
    },
    {
      "name": "Mie Goreng",
      "rating": 4.8,
      "favorite": false,
      "desc":
          "Mie goreng favorit anak kos yang mudah dibuat."
    },
    {
      "name": "Ayam Kecap",
      "rating": 4.7,
      "favorite": false,
      "desc":
          "Ayam manis gurih dengan bumbu kecap."
    },
    {
      "name": "Sop Ayam",
      "rating": 4.8,
      "favorite": false,
      "desc":
          "Sup ayam hangat dengan sayuran segar."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Rekomendasi Resep"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          final recipe = recipes[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(15),
            ),
            child: ListTile(
              contentPadding:
                  const EdgeInsets.all(12),

              leading: CircleAvatar(
                radius: 30,
                child: Icon(
                  Icons.restaurant_menu,
                  size: 30,
                ),
              ),

              title: Text(
                recipe["name"],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              subtitle: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 5),

                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: Colors.orange,
                        size: 18,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        recipe["rating"]
                            .toString(),
                      ),
                    ],
                  ),

                  const SizedBox(height: 5),

                  Text(recipe["desc"]),
                ],
              ),

              trailing: IconButton(
                icon: Icon(
                  recipe["favorite"]
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: Colors.red,
                ),
                onPressed: () {
                  setState(() {
                    recipe["favorite"] =
                        !recipe["favorite"];
                  });
                },
              ),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        RecipeDetailPage(
                      recipe: recipe,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class RecipeDetailPage extends StatelessWidget {
  final Map<String, dynamic> recipe;

  const RecipeDetailPage({
    super.key,
    required this.recipe,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(recipe["name"]),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Center(
              child: Icon(
                Icons.restaurant,
                size: 120,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              recipe["name"],
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                const Icon(
                  Icons.star,
                  color: Colors.orange,
                ),
                Text(
                  " ${recipe["rating"]}",
                ),
              ],
            ),

            const SizedBox(height: 20),

            Text(
              recipe["desc"],
              style: const TextStyle(
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Langkah Memasak",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              """
1. Siapkan semua bahan.
2. Panaskan minyak.
3. Masukkan bumbu.
4. Tambahkan bahan utama.
5. Aduk hingga matang.
6. Sajikan selagi hangat.
""",
            ),
          ],
        ),
      ),
    );
  }
}