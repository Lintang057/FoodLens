import 'package:flutter/material.dart';
import '../data/recipes.dart';
import 'recipe_detail_page.dart';

class RecipeListPage extends StatefulWidget {
  const RecipeListPage({super.key});

  @override
  State<RecipeListPage> createState() =>
      _RecipeListPageState();
}

class _RecipeListPageState
    extends State<RecipeListPage> {
  String search = "";

  @override
  Widget build(BuildContext context) {
    final filtered = recipes
        .where(
          (r) => r.name
              .toLowerCase()
              .contains(
                search.toLowerCase(),
              ),
        )
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Resep Indonesia"),
      ),
      body: Column(
        children: [
          Padding(
            padding:
                const EdgeInsets.all(12),
            child: TextField(
              decoration:
                  const InputDecoration(
                hintText:
                    "Cari resep...",
                prefixIcon:
                    Icon(Icons.search),
                border:
                    OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  search = value;
                });
              },
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (
                context,
                index,
              ) {
                final recipe =
                    filtered[index];

                return Card(
                  margin:
                      const EdgeInsets.all(
                          10),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius:
                          BorderRadius
                              .circular(
                                  10),
                      child:
                          Image.network(
                        recipe.image,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title:
                        Text(recipe.name),
                    trailing:
                        const Icon(
                      Icons
                          .arrow_forward_ios,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              RecipeDetailPage(
                            recipe:
                                recipe,
                          ),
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