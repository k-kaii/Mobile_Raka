import 'package:flutter/material.dart';

class Phone {
  final String name;
  final String brand;
  final String image;
  final String description;
  final int price;
  final String chipset;
  final String ram;
  final String storage;
  final String screen;
  final String battery;
  final String camera;
  final String color;

  const Phone({
    required this.name,
    required this.brand,
    required this.image,
    required this.description,
    required this.price,
    required this.chipset,
    required this.ram,
    required this.storage,
    required this.screen,
    required this.battery,
    required this.camera,
    required this.color,
  });
}

/// Format angka ke Rupiah, contoh: 12500000 -> Rp 12.500.000
String formatRupiah(int value) {
  final s = value.toString();
  final buffer = StringBuffer();
  for (int i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buffer.write('.');
    buffer.write(s[i]);
  }
  return 'Rp $buffer';
}

/// Warna khas tiap merek
Color brandColor(String brand) {
  switch (brand) {
    case 'Apple':
      return const Color(0xFF455A64);
    case 'Samsung':
      return const Color(0xFF1428A0);
    case 'Xiaomi':
      return const Color(0xFFFF6900);
    case 'OPPO':
      return const Color(0xFF1B8A5A);
    case 'Google':
      return const Color(0xFF4285F4);
    case 'vivo':
      return const Color(0xFF415FFF);
    case 'Realme':
      return const Color(0xFFE6B800);
    case 'Nothing':
      return const Color(0xFFD71921);
    default:
      return Colors.blueGrey;
  }
}

/// Gambar jaringan dengan tampilan cadangan yang rapi bila gagal / kosong
class PhoneImage extends StatelessWidget {
  final String url;
  final String brand;
  final double? width;
  final double? height;
  final BoxFit fit;

  const PhoneImage({
    super.key,
    required this.url,
    required this.brand,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  Widget _fallback() {
    final c = brandColor(brand);
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [c.withValues(alpha: 0.25), c.withValues(alpha: 0.6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Center(
        child: Icon(Icons.smartphone, size: 40, color: Colors.white),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty) return _fallback();
    return Image.network(
      url,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return SizedBox(
          width: width,
          height: height,
          child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
        );
      },
      errorBuilder: (context, error, stackTrace) => _fallback(),
    );
  }
}

/// Data produk.
const List<Phone> phones = [
  Phone(
    name: 'iPhone 18 Pro Max 2 TB',
    brand: 'Apple',
    image:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRBf3rUb0k1Vm2XJq6aikRp9U6B6CMVsCIPkZMEI4NWOA&s=10',
    description:
        'iPhone flagship dengan warna Burgundy yang elegan. Performa tertinggi, kamera profesional, dan penyimpanan raksasa 2 TB untuk semua kebutuhan kreatif Anda.',
    price: 34999000,
    chipset: 'Apple A20 Pro',
    ram: '12 GB',
    storage: '2 TB',
    screen: '6.9" LTPO OLED 120Hz',
    battery: '4.800 mAh',
    camera: '48 MP + 48 MP + 12 MP',
    color: 'Burgundy',
  ),
  Phone(
    name: 'iPhone 17 Pro Max 2 TB',
    brand: 'Apple',
    image:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSBMaivz9n4cZU3TukGW4r6ai99zP03nr40kW9_cWJa1A&s=10',
    description:
        'Tampil berani dengan warna Orange. Desain aluminium unibody, kamera telefoto canggih, dan baterai tahan seharian penuh.',
    price: 30999000,
    chipset: 'Apple A19 Pro',
    ram: '12 GB',
    storage: '2 TB',
    screen: '6.9" LTPO OLED 120Hz',
    battery: '4.700 mAh',
    camera: '48 MP + 48 MP + 48 MP',
    color: 'Cosmic Orange',
  ),
  Phone(
    name: 'iPhone 16 Pro Max 2 TB',
    brand: 'Apple',
    image:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRLHe12unvm1RVGRpeBZ0bGzN7CEAVtgZVlW0Ee54cB4A&s=10',
    description:
        'Dilengkapi tombol Camera Control untuk mengambil foto dan video dengan gestur cepat. Cocok untuk kreator konten.',
    price: 27499000,
    chipset: 'Apple A18 Pro',
    ram: '8 GB',
    storage: '2 TB',
    screen: '6.9" LTPO OLED 120Hz',
    battery: '4.685 mAh',
    camera: '48 MP + 48 MP + 12 MP',
    color: 'Desert Titanium',
  ),
  Phone(
    name: 'iPhone 15 Pro Max 2 TB',
    brand: 'Apple',
    image:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQRLpkY3fRLh-1_lwD0qdN2af7rEnBRaKrhQAgJGKQdUw&s=10',
    description:
        'Generasi pertama iPhone berbahan Titanium: ringan, kokoh, dan tetap kencang untuk penggunaan harian maupun gaming.',
    price: 23999000,
    chipset: 'Apple A17 Pro',
    ram: '8 GB',
    storage: '2 TB',
    screen: '6.7" Super Retina XDR 120Hz',
    battery: '4.422 mAh',
    camera: '48 MP + 12 MP + 12 MP',
    color: 'Natural Titanium',
  ),
  Phone(
    name: 'Galaxy S25 Ultra',
    brand: 'Samsung',
    image:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSI34wrQTuIL__jrhc4pzEkSzLGO29JC0mal-SCr2L_4Q&s=10',
    description:
        'Flagship Android dengan S Pen, layar Dynamic AMOLED 2X yang sangat cerah, dan fitur Galaxy AI untuk produktivitas maksimal.',
    price: 21999000,
    chipset: 'Snapdragon 8 Elite',
    ram: '12 GB',
    storage: '512 GB',
    screen: '6.9" Dynamic AMOLED 2X 120Hz',
    battery: '5.000 mAh',
    camera: '200 MP + 50 MP + 10 MP + 50 MP',
    color: 'Titanium Silverblue',
  ),
  Phone(
    name: 'Galaxy Z Fold7',
    brand: 'Samsung',
    image:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRm_RapG5RDkhlEbkcCqxCBlU50bL4RWk9kdRxLFctS1g&s=10',
    description:
        'HP lipat tipis dengan layar tablet 8 inci. Multitasking lebih leluasa, cocok untuk bekerja sambil bepergian.',
    price: 29999000,
    chipset: 'Snapdragon 8 Elite',
    ram: '12 GB',
    storage: '512 GB',
    screen: '8.0" Dynamic AMOLED 2X 120Hz',
    battery: '4.400 mAh',
    camera: '200 MP + 12 MP + 10 MP',
    color: 'Blue Shadow',
  ),
  Phone(
    name: 'Xiaomi 15 Ultra',
    brand: 'Xiaomi',
    image:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQnpV2lZBgxlh52nEv6LMet6eYLIbW79YeyZpn2wPO01w&s=10',
    description:
        'Kamera hasil kolaborasi Leica dengan sensor besar dan zoom optik jernih. Performa tinggi dengan pengisian daya super cepat.',
    price: 19999000,
    chipset: 'Snapdragon 8 Elite',
    ram: '16 GB',
    storage: '512 GB',
    screen: '6.73" AMOLED 120Hz',
    battery: '6.000 mAh',
    camera: '50 MP + 50 MP + 50 MP + 200 MP',
    color: 'Black',
  ),
  Phone(
    name: 'OPPO Find X8 Pro',
    brand: 'OPPO',
    image:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT_cVk5olceLzvmFFN_W-lxLcuePoGJvrp2Q_GwzG0J2Q&s=10',
    description:
        'Desain premium dengan dua kamera periskop dan sistem Hasselblad. Baterai besar dengan pengisian cepat.',
    price: 17999000,
    chipset: 'Dimensity 9400',
    ram: '16 GB',
    storage: '512 GB',
    screen: '6.78" LTPO AMOLED 120Hz',
    battery: '5.910 mAh',
    camera: '50 MP + 50 MP + 50 MP + 50 MP',
    color: 'Pearl White',
  ),
  Phone(
    name: 'Pixel 10 Pro',
    brand: 'Google',
    image:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQvlNUdxRU0Zo6roiDuSkbg0zeoRLMVGOxDtcO3KTDK4g&s=10',
    description:
        'Pengalaman Android murni dengan fitur AI Google terdepan, kamera komputasional andal, dan update software jangka panjang.',
    price: 17499000,
    chipset: 'Google Tensor G5',
    ram: '16 GB',
    storage: '256 GB',
    screen: '6.3" LTPO OLED 120Hz',
    battery: '4.870 mAh',
    camera: '50 MP + 48 MP + 48 MP',
    color: 'Obsidian',
  ),
  Phone(
    name: 'vivo X200 Pro',
    brand: 'vivo',
    image:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT6d1N3gJ7DIPyOm8VHZvi7NaSwUOX7P_d71QTyAi2DJg&s=10',
    description:
        'Kamera telefoto 200 MP kolaborasi ZEISS untuk foto jarak jauh yang tajam, ditambah baterai besar yang awet.',
    price: 16499000,
    chipset: 'Dimensity 9400',
    ram: '16 GB',
    storage: '512 GB',
    screen: '6.78" AMOLED 120Hz',
    battery: '6.000 mAh',
    camera: '50 MP + 50 MP + 200 MP',
    color: 'Titanium',
  ),
  Phone(
    name: 'Realme GT 7 Pro',
    brand: 'Realme',
    image:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR-ASMoTtdfzfQ7shD842jRIAwmOLVJfJUFhHua0qMjDQ&s=10',
    description:
        'HP performa tinggi dengan harga bersahabat. Layar sangat terang dan cocok untuk gamer yang mengutamakan kecepatan.',
    price: 11999000,
    chipset: 'Snapdragon 8 Elite',
    ram: '12 GB',
    storage: '256 GB',
    screen: '6.78" LTPO AMOLED 120Hz',
    battery: '6.500 mAh',
    camera: '50 MP + 50 MP + 8 MP',
    color: 'Mars Orange',
  ),
  Phone(
    name: 'Nothing Phone (3)',
    brand: 'Nothing',
    image:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSkOyqMjv4j3ajdfs3xGV_UUsJEIm6njzFjaCSiHNWfTw&s=10',
    description:
        'Desain transparan khas dengan Glyph Interface. Tampilan unik, software bersih, dan performa mulus.',
    price: 12999000,
    chipset: 'Snapdragon 8s Gen 4',
    ram: '12 GB',
    storage: '256 GB',
    screen: '6.67" AMOLED 120Hz',
    battery: '5.150 mAh',
    camera: '50 MP + 50 MP + 50 MP',
    color: 'White',
  ),
];