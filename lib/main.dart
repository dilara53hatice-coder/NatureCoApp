import 'package:flutter/material.dart';
import 'dart:ui'; // Arka planı bulandırma efekti için.

void main() => runApp(const NatureCoApp());

// Product sınıfı: Ürünlerin adı, resmi ve açıklaması tek bir yerde.
class Product {
  final String name, image, desc;
  Product({required this.name, required this.image, required this.desc});
}

class NatureCoApp extends StatelessWidget {
  const NatureCoApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner:
        false, // Sağ üstteki debug yazısını tasarımı bozmasın diye kapattım.
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      useMaterial3: true,
    ),
    home: const WelcomePage(),
  );
}

// --- 1. SAYFA: GİRİŞ ---
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Stack(
      children: [
        // Stack: Arka plan resminin üzerine buton ve yazı koymak için.
        Positioned.fill(
          child: Image.asset("lib/assets/doga.jpg", fit: BoxFit.cover),
        ),
        Container(
          color: Colors.black45,
        ), // Karartma: Beyaz yazıların resmin üzerinde daha net görünmesini sağladı.
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.spa, size: 70, color: Colors.white),
              const Text(
                "NatureCo",
                style: TextStyle(
                  fontSize: 45,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  "Doğanın kalbinden gelen eşsiz bakım",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (c) => const CategoryPage()),
                ),
                child: const Text("KEŞFET"),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

// --- 2. SAYFA: KATEGORİLER ---
class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});
  @override
  Widget build(BuildContext context) {
    // Kategorileri ve ikonları kolayca yönetmek için.
    final Map<String, dynamic> cats = {
      "Yüz Yıkama Jelleri": Icons.water_drop,
      "Serumlar": Icons.science,
      "Güneş Kremleri": Icons.wb_sunny,
      "Nemlendiriciler": Icons.eco,
    };
    // Ürün listesini kategorilere göre ayırma
    final Map<String, List<Product>> data = {
      "Yüz Yıkama Jelleri": [
        Product(
          name: "Pembe Yüz Temizleme Jeli",
          image: "lib/assets/yuz_yikama1.png",
          desc: "Nazik temizlik.Hassas ciltler",
        ),
        Product(
          name: "Yeşil Yüz Temzileme Jeli",
          image: "lib/assets/yuz_yikama2.png",
          desc: "Derinlemsine temizlik.Tüm citler",
        ),
      ],
      "Serumlar": [
        Product(
          name: "Canlandırıcı",
          image: "lib/assets/serum1.png",
          desc: "Yenileyici.",
        ),
        Product(
          name: "Dengeleyici",
          image: "lib/assets/serum2.png",
          desc: "Ton eşitleyici.",
        ),
        Product(
          name: "Hidro-Mavi",
          image: "lib/assets/serum3.png",
          desc: "Yoğun nem.",
        ),
      ],
      "Güneş Kremleri": [
        Product(
          name: "SPF 50+",
          image: "lib/assets/gunes_kremi1.png",
          desc: "Tam koruma.",
        ),
        Product(
          name: "Günlük",
          image: "lib/assets/gunes_kremi2.png",
          desc: "Hafif formül.",
        ),
      ],
      "Nemlendiriciler": [
        Product(
          name: "Yumuşatıcı",
          image: "lib/assets/nemlendirici1.png",
          desc: "Besleyici.",
        ),
        Product(
          name: "Onarıcı",
          image: "lib/assets/nemlendirici2.png",
          desc: "Yoğun bakım.",
        ),
      ],
    };

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("Kategoriler", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset("lib/assets/doga.jpg", fit: BoxFit.cover),
          ),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: Container(color: Colors.black26),
          ),
          GridView.count(
            // GridView: Kategorileri yan yana 2'li kutular (grid) halinde dizmek için.
            padding: const EdgeInsets.fromLTRB(20, 100, 20, 20),
            crossAxisCount: 2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            children: cats.keys
                .map(
                  (name) => GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (c) =>
                            ProductListPage(title: name, products: data[name]!),
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white10,
                            border: Border.all(color: Colors.white24),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(cats[name], color: Colors.white, size: 35),
                              Text(
                                name,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

// --- 3. SAYFA: ÜRÜN LİSTELEME ---
class ProductListPage extends StatelessWidget {
  final String title;
  final List<Product> products;
  const ProductListPage({
    super.key,
    required this.title,
    required this.products,
  });
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    // ListView.builder: Ürün sayısına göre otomatik liste oluşturup ve performansı koruyor.
    body: ListView.builder(
      itemCount: products.length,
      itemBuilder: (c, i) => Card(
        margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        child: ListTile(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (c) => DetailPage(p: products[i])),
          ),
          leading: Image.asset(products[i].image, width: 50),
          title: Text(
            products[i].name,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          // Row: Yıldız ikonu ve açıklamayı yan yana hizalamak için.
          subtitle: Row(
            children: [
              const Icon(Icons.star, size: 14, color: Colors.amber),
              const SizedBox(width: 5),
              Expanded(child: Text(products[i].desc, maxLines: 1)),
            ],
          ),
        ),
      ),
    ),
  );
}

// --- 4. SAYFA: ÜRÜN DETAYI ---
class DetailPage extends StatelessWidget {
  final Product p;
  const DetailPage({super.key, required this.p});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(p.name)),
    body: Column(
      children: [
        // Expanded: Resmin ekranın üst kısmındaki boşluğun tamamını kaplattım.
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Image.asset(p.image),
          ),
        ),
        // Alt panel: Beyaz kutu içinde ürün adı ve açıklamasını gösterdim.
        Container(
          padding: const EdgeInsets.all(40),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: Column(
            children: [
              Text(
                p.name,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              const Divider(height: 30), // İnce ayraç çizgisi.
              Text(
                p.desc,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, color: Colors.black87),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
