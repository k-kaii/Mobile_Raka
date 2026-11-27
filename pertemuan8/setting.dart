import 'package:flutter/material.dart';
import 'package:pertemuan8/theme.dart';
import 'package:provider/provider.dart';

class HalamanSetting extends StatefulWidget {
  const HalamanSetting({super.key});

  @override
  State<HalamanSetting> createState() => _HalamanSettingState();
}

class _HalamanSettingState extends State<HalamanSetting> {
  final TextEditingController _namaController = TextEditingController();
  late final ThemeProvider _provider;

  @override
  void initState() {
    super.initState();
    _provider = context.read<ThemeProvider>();
    _namaController.text = _provider.namaPengguna;

    // Jika data dari SharedPreferences belum selesai dimuat saat initState,
    // isi kolom nama begitu data tersedia.
    _provider.addListener(_syncNama);
  }

  void _syncNama() {
    final nama = _provider.namaPengguna;
    if (_namaController.text.isEmpty && nama.isNotEmpty) {
      _namaController.text = nama;
    }
  }

  @override
  void dispose() {
    _provider.removeListener(_syncNama);
    _namaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    return Scaffold(
      appBar: AppBar(
        leading: Icon(isDark ? Icons.dark_mode : Icons.light_mode),
        title: const Text('pengaturan tema'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Sapaan nama pengguna
            if (themeProvider.namaPengguna.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(
                  'Halo, ${themeProvider.namaPengguna}!',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(50),
                child: Column(
                  children: [
                    Icon(
                      isDark ? Icons.dark_mode : Icons.light_mode,
                      size: 65,
                      color: isDark
                          ? const Color.fromARGB(255, 244, 131, 2)
                          : const Color.fromARGB(255, 255, 230, 68),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      isDark ? 'Mode gelap aktif' : 'mode terang aktif',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),

            Card(
              child: SwitchListTile(
                secondary: Icon(isDark ? Icons.dark_mode : Icons.light_mode),
                title: const Text('mode gelap'),
                subtitle: Text(isDark ? 'aktif' : 'nonaktif'),
                value: isDark,
                onChanged: (value) {
                  context.read<ThemeProvider>().toggelTheme(value);
                },
              ),
            ),
            const SizedBox(height: 10),

            // Input nama pengguna
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextField(
                      controller: _namaController,
                      decoration: const InputDecoration(
                        labelText: 'Nama pengguna',
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          context
                              .read<ThemeProvider>()
                              .simpanNama(_namaController.text.trim());
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Nama tersimpan')),
                          );
                        },
                        child: const Text('Simpan'),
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