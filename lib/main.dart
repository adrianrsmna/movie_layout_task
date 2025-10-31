import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart'; // Untuk bagian "Now Playing"

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Task 1 Mandatory',
      theme: ThemeData(
        brightness: Brightness.dark, // Tema gelap
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          elevation: 0,
        ),
      ),
      home: const MovieLayoutScreen(),
    );
  }
}

class MovieLayoutScreen extends StatelessWidget {
  const MovieLayoutScreen({super.key});

  // Data dummy untuk carousel "Now Playing"
  final List<String> nowPlayingImages = const [
    'https://picsum.photos/id/237/600/400', // Ganti dengan URL gambar Dead Pool jika ada
    'https://picsum.photos/id/238/600/400',
    'https://picsum.photos/id/239/600/400',
  ];

  // Data dummy untuk daftar film di bawah
  final List<Map<String, dynamic>> movieLists = const [
    {'title': 'Trending', 'images': ['https://picsum.photos/id/10/200/300', 'https://picsum.photos/id/11/200/300', 'https://picsum.photos/id/12/200/300', 'https://picsum.photos/id/13/200/300']},
    {'title': 'Top Rated', 'images': ['https://picsum.photos/id/14/200/300', 'https://picsum.photos/id/15/200/300', 'https://picsum.photos/id/16/200/300', 'https://picsum.photos/id/17/200/300']},
    {'title': 'Popular', 'images': ['https://picsum.photos/id/18/200/300', 'https://picsum.photos/id/19/200/300', 'https://picsum.photos/id/20/200/300', 'https://picsum.photos/id/21/200/300']},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Now Playing', style: TextStyle(color: Colors.red)),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // === 1. Bagian Now Playing (Carousel) ===
            _buildNowPlayingCarousel(),
            const SizedBox(height: 15),

            // === 2. Daftar Film/Kategori ===
            ...movieLists.map((list) {
              return MovieCategoryRow(
                title: list['title'],
                imageUrls: list['images'],
              );
            }),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Widget untuk Carousel Slider di bagian atas
  Widget _buildNowPlayingCarousel() {
    return CarouselSlider(
      options: CarouselOptions(
        height: 350.0,
        enlargeCenterPage: true,
        autoPlay: true,
        aspectRatio: 16 / 9,
        autoPlayCurve: Curves.fastOutSlowIn,
        enableInfiniteScroll: true,
        autoPlayAnimationDuration: const Duration(milliseconds: 800),
        viewportFraction: 0.8,
      ),
      items: nowPlayingImages.map((i) {
        return Builder(
          builder: (BuildContext context) {
            return Container(
              width: MediaQuery.of(context).size.width,
              margin: const EdgeInsets.symmetric(horizontal: 5.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.red,
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  i,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const Center(child: CircularProgressIndicator(color: Colors.red));
                  },
                ),
              ),
            );
          },
        );
      }).toList(),
    );
  }
}

// Widget terpisah untuk setiap baris kategori film (Trending, Popular, dll.)
class MovieCategoryRow extends StatelessWidget {
  final String title;
  final List<String> imageUrls;

  const MovieCategoryRow({
    super.key,
    required this.title,
    required this.imageUrls,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.red,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          height: 200, // Tinggi tetap untuk ListView horizontal
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: imageUrls.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(left: index == 0 ? 15.0 : 8.0, right: index == imageUrls.length - 1 ? 15.0 : 0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    imageUrls[index],
                    width: 120,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const Center(
                        child: SizedBox(
                          width: 50,
                          height: 50,
                          child: CircularProgressIndicator(color: Colors.red),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 15),
      ],
    );
  }
}