import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

import 'home_page.dart';
import '../data/history_data.dart';

class ScanPage extends StatefulWidget {
  const ScanPage({super.key});

  @override
  State<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<ScanPage> {
  File? image;

  String ingredients = "";
  bool isLoading = false;

  final ImagePicker picker = ImagePicker();

  Future<void> pickImage() async {
    final XFile? picked = await picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );

    if (picked == null) return;

    setState(() {
      image = File(picked.path);
      ingredients = "";
    });

    await scanImage();
  }

  Future<void> saveToHistory(String result) async {
    try {
      const baseUrl = "http://10.27.114.228:8000";

      await http.post(
        Uri.parse("$baseUrl/history"),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "result": result,
          "time": DateTime.now().toString(),
        }),
      );
    } catch (e) {
      debugPrint("Gagal simpan history: $e");
    }
  }

  Future<void> scanImage() async {
    if (image == null) return;

    setState(() {
      isLoading = true;
    });

    try {
      const baseUrl = "http://10.27.114.228:8000";

      var request = http.MultipartRequest(
        "POST",
        Uri.parse("$baseUrl/scan"),
      );

      request.files.add(
        await http.MultipartFile.fromPath(
          "file",
          image!.path,
        ),
      );

      var response = await request.send();

      if (response.statusCode == 200) {
        var body =
            await response.stream.bytesToString();

        final data = jsonDecode(body);

        final result =
            data["result"] ?? "Tidak ada hasil";

        setState(() {
          ingredients = result;
        });

        // SIMPAN KE HISTORY FLUTTER
        historyRecipes.insert(0, {
          "title": result.split("\n").first,
          "result": result,
          "date":
              DateTime.now().toString()
        });

        // SIMPAN KE BACKEND
        await saveToHistory(result);
      } else {
        setState(() {
          ingredients =
              "Server Error (${response.statusCode})";
        });
      }
    } catch (e) {
      setState(() {
        ingredients = "Error: $e";
      });
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Scan Bahan"),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (_) => const HomePage(),
              ),
              (route) => false,
            );
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            image == null
                ? Container(
                    height: 250,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius:
                          BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.image,
                      size: 120,
                      color: Colors.grey,
                    ),
                  )
                : ClipRRect(
                    borderRadius:
                        BorderRadius.circular(20),
                    child: Image.file(
                      image!,
                      height: 250,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed:
                    isLoading ? null : pickImage,
                icon:
                    const Icon(Icons.camera_alt),
                label:
                    const Text("Scan Sekarang"),
              ),
            ),

            const SizedBox(height: 20),

            if (isLoading)
              const Column(
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 10),
                  Text("Menganalisis gambar...")
                ],
              ),

            if (ingredients.isNotEmpty &&
                !isLoading)
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(15),
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.restaurant),
                          SizedBox(width: 8),
                          Text(
                            "Hasil Analisis",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const Divider(),

                      Text(
                        ingredients,
                        style:
                            const TextStyle(
                          fontSize: 16,
                        ),
                      ),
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