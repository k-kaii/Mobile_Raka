import 'package:flutter/material.dart';
import 'package:p6_katalogwisata/detailPage.dart';

class HomePage extends StatelessWidget {
  final List<Map<String, String>> travelData;

  const HomePage({super.key, required this.travelData});

  // Fungsi untuk berpindah ke halaman detail
  void openDetail(BuildContext context, Map<String, String> item, String heroTag) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailPage(item: item, heroTag: heroTag),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Katalog Wisata'),
          bottom: TabBar(
            indicatorSize: .label,
            tabs: [
              Tab(icon: Icon(Icons.view_agenda_sharp), text: 'List View'),
              Tab(icon: Icon(Icons.grid_view_rounded), text: 'Grid View'),
            ],
          ),
        ),
        body: TabBarView(
          children: [buildListView(), buildGridView()],
        ),
      ),
    );
  }

  Widget buildListView() {
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: travelData.length,
      itemBuilder: (context, index) {
        final item = travelData[index];
        // Tag dibedakan antara list & grid agar tidak bentrok
        final heroTag = 'list-${item['nama']}';

        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: ListTile(
            onTap: () => openDetail(context, item, heroTag),
            leading: Hero(
              tag: heroTag,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  item['gambar']!,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            title: Text(item['nama']!),
            subtitle: Text(item['lokasi']!),
            trailing: Icon(Icons.chevron_right),
          ),
        );
      },
    );
  }

  Widget buildGridView() {
    return GridView.builder(
      padding: EdgeInsets.all(16),
      itemCount: travelData.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, //menetukan banyak kolom grid (kesamping)
        mainAxisSpacing: 16, //atur atas bawah
        crossAxisSpacing: 16, //atur kiri kanan
        childAspectRatio: 1,
      ),
      itemBuilder: (context, index) {
        final item = travelData[index];
        final heroTag = 'grid-${item['nama']}';

        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            fit: .expand,
            children: [
              Hero(
                tag: heroTag,
                child: Image.network(item['gambar']!, fit: .cover),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [Colors.black87, Colors.transparent],
                  ),
                ),
              ),
              Positioned(
                bottom: 12,
                left: 12,
                right: 12,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['nama']!,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      item['lokasi']!,
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
              // Lapisan paling atas agar efek ripple terlihat & item bisa diklik
              Positioned.fill(
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => openDetail(context, item, heroTag),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
