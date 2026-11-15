import 'package:flutter/material.dart';
import 'package:p6_katalogwisata/homePage.dart';

void main() {
  runApp(const MyApp());
}

final List<Map<String, String>> travelData = [
  {
    'nama': 'Ranu Kumbolo',
    'gambar':
        'https://th.bing.com/th/id/OIP.elB4sxf8317wGVp_IorFbAHaEK?w=363&h=180&c=7&r=0&o=7&pid=1.7&rm=3',
    'lokasi': 'Jawa Timur',
    'deskripsi':
        'Ranu Kumbolo adalah danau di ketinggian sekitar 2.400 mdpl di kawasan Taman Nasional Bromo Tengger Semeru. Danau ini menjadi tempat favorit para pendaki untuk berkemah dan menikmati matahari terbit.',
  },

  {
    'nama': 'Gunung Rinjani',
    'gambar':
        'https://images.unsplash.com/photo-1659700387819-5f1734834dcc?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
    'lokasi': 'Nusa Tenggara Barat',
    'deskripsi':
        'Gunung Rinjani adalah gunung berapi tertinggi kedua di Indonesia dengan ketinggian 3.726 mdpl di Pulau Lombok. Terkenal dengan danau Segara Anak dan pemandangan kawahnya yang megah.',
  },

   {
    'nama': 'Gunung Gede Pangrango',
    'gambar':
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSezzacryVfcWcbutAA9NrAAwc9TopXPtIK50tADmYeQw&s',
    'lokasi': 'Jawa Barat',
    'deskripsi':
        'Gunung Gede Pangrango adalah kompleks pegunungan api kembar di Jawa Barat yang terletak dalam wilayah Taman Nasional Gunung Gede Pangrango (TNGGP), mencakup Kabupaten Bogor, Kabupaten Cianjur, dan Kabupaten Sukabumi. Kawasan ini merupakan salah satu taman nasional tertua di Indonesia yang diumumkan sejak tahun 1980.',
  },

   {
    'nama': 'Gunung Merbabu',
    'gambar':
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRzd5UhsUQ-XI6MKcKEvN3A6CaLr95EQ44ttp8KeE1qCw&s=10',
    'lokasi': 'Jawa Tengah',
    'deskripsi':
        'Gunung Merbabu adalah gunung api bertipe stratovolcano yang terletak di Provinsi Jawa Tengah, membentang di wilayah Kabupaten Magelang, Kabupaten Boyolali, dan Kabupaten Semarang.',
  },


];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Katalog Wisata',
      debugShowCheckedModeBanner: false,
      home: HomePage(travelData: travelData),
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          centerTitle: true,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
        ),
      ),
    );
  }
}
