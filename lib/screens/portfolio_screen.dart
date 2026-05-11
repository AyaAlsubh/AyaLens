import 'package:flutter/material.dart';

class PortfolioScreen extends StatefulWidget {
  const PortfolioScreen({super.key});

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen> {
  String selectedCategory = "All";

  final List<Map<String, String>> allPhotos = [
    {
      "image": "https://images.unsplash.com/photo-1531746020798-e6953c6e8e04",
      "type": "Studio"
    },
    {
      "image": "https://images.unsplash.com/photo-1503454537195-1dcabb73ffb9",
      "type": "Kids"
    },
    {
      "image": "https://images.unsplash.com/photo-1606216794074-735e91aa2c92",
      "type": "Wedding"
    },
    {
      "image": "https://images.unsplash.com/photo-1537633552985-df8429e8048b",
      "type": "Outdoor"
    },
    {
      "image": "https://images.unsplash.com/photo-1500375592092-40eb2168fd21",
      "type": "Outdoor"
    },
  ];

  List<Map<String, String>> get filteredPhotos {
    if (selectedCategory == "All") return allPhotos;
    return allPhotos
        .where((p) => p["type"] == selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Portfolio 🖼️"),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      body: Column(
        children: [

          // 🔘 Filters
          SizedBox(
            height: 60,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              children: [
                category("All"),
                category("Studio"),
                category("Outdoor"),
                category("Wedding"),
                category("Kids"),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // 📸 Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filteredPhotos.length,
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemBuilder: (context, i) {
                final photo = filteredPhotos[i];

                return ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [

                      Image.network(
                        photo["image"]!,
                        fit: BoxFit.cover,
                      ),

                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              Colors.black.withOpacity(0.6),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),

                      Positioned(
                        bottom: 8,
                        left: 8,
                        child: Text(
                          photo["type"]!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget category(String title) {
    final isSelected = selectedCategory == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = title;
        });
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFFFF4D8D)
              : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }
}