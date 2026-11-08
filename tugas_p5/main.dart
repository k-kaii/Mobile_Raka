import 'package:flutter/material.dart';
import 'package:p5_navigasi/detail.page.dart';
import 'package:p5_navigasi/phone.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar Smartphone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.blueGrey,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedBrand = 'Semua';

  List<String> get brands => ['Semua', ...{for (final p in phones) p.brand}];

  @override
  Widget build(BuildContext context) {
    final filtered = selectedBrand == 'Semua'
        ? phones
        : phones.where((p) => p.brand == selectedBrand).toList();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Daftar Smartphone'),
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
        leading: const Icon(Icons.smartphone),
      ),
      body: Column(
        children: [
          // Filter merek
          SizedBox(
            height: 56,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              itemCount: brands.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final b = brands[i];
                final selected = b == selectedBrand;
                return ChoiceChip(
                  label: Text(b),
                  selected: selected,
                  selectedColor: Colors.blueGrey,
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                  checkmarkColor: Colors.white,
                  onSelected: (_) => setState(() => selectedBrand = b),
                );
              },
            ),
          ),

          // Daftar produk
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 12),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final phone = filtered[index];
                return _PhoneCard(phone: phone);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _PhoneCard extends StatelessWidget {
  final Phone phone;

  const _PhoneCard({required this.phone});

  @override
  Widget build(BuildContext context) {
    final color = brandColor(phone.brand);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DetailPage(phone: phone)),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              Hero(
                tag: 'phone-${phone.name}',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: PhoneImage(
                    url: phone.image,
                    brand: phone.brand,
                    width: 84,
                    height: 84,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      phone.brand.toUpperCase(),
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                        color: color,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      phone.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      formatRupiah(phone.price),
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                        color: Colors.red,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${phone.ram} • ${phone.storage}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}