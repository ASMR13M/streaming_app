import 'dart:math';
import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';

void main() => runApp(MonApplication());

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Streaming App',
      theme: ThemeData(primarySwatch: Colors.amber),
      home: const MaPremierePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MaPremierePage extends StatefulWidget {
  const MaPremierePage({super.key});

  @override
  _MaPremierePageState createState() => _MaPremierePageState();
}

class _MaPremierePageState extends State<MaPremierePage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.list),
          onPressed: () {},
        ),
        title: const Text('Vos émissions en streaming'),
        backgroundColor: Colors.amber,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // TODO: recherche
            },
          ),
        ],
      ),
      body: const Center(child: partieGrilleImage()),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Recherche'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

// ---------------------- Widgets au niveau racine ----------------------

class IdentificationStreaming extends StatelessWidget {
  final String tagStream;
  final String imageStream;
  final String nomStream;
  final String chaineRadio;

  const IdentificationStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    required this.nomStream,
    required this.chaineRadio,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AlbumStreaming(
              tagStream: tagStream,
              imageStream: imageStream,
              nomStream: nomStream,
              chaineRadio: chaineRadio,
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 2))],
          color: Colors.white,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Hero(
                tag: tagStream,
                child: Image.asset(imageStream, height: 120, fit: BoxFit.cover),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(nomStream, style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(chaineRadio, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class partieGrilleImage extends StatelessWidget {
  const partieGrilleImage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveGridList(
      desiredItemWidth: 160,
      minSpacing: 8,
      children: const [
        IdentificationStreaming(
          tagStream: 'stream_news',
          imageStream: 'assets/images/news.jpg',
          nomStream: 'Que des news',
          chaineRadio: 'Radio 4',
        ),
        IdentificationStreaming(
          tagStream: 'stream_jazz',
          imageStream: 'assets/images/jazz.jpg',
          nomStream: 'Soirée Jazz',
          chaineRadio: 'Jazz FM',
        ),
        IdentificationStreaming(
          tagStream: 'stream_sport',
          imageStream: 'assets/images/sport.jpg',
          nomStream: 'Sport 24/7',
          chaineRadio: 'Sport Radio',
        ),
      ],
    );
  }
}

class AlbumStreaming extends StatelessWidget {
  final String tagStream;
  final String imageStream;
  final String nomStream;
  final String chaineRadio;

  const AlbumStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    required this.nomStream,
    required this.chaineRadio,
  });

  String randomDate() {
    final r = Random();
    final d = DateTime.now().subtract(Duration(days: r.nextInt(60)));
    return "${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Hero(
            tag: tagStream,
            child: Image.asset(imageStream, width: double.infinity, height: 300, fit: BoxFit.cover),
          ),
          Positioned(
            top: 40,
            left: 8,
            child: CircleAvatar(
              backgroundColor: Colors.black45,
              child: IconButton(
                icon: const Icon(Icons.arrow_back),
                color: Colors.white,
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),
          DraggableScrollableSheet(
            initialChildSize: 0.55,
            minChildSize: 0.55,
            maxChildSize: 0.95,
            builder: (context, scrollController) {
              final rnd = Random();
              return Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text(nomStream, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    Text(chaineRadio, style: TextStyle(color: Colors.grey[600])),
                    const SizedBox(height: 16),
                    for (var i = 0; i < 5; i++)
                      ListTile(
                        leading: IconButton(icon: const Icon(Icons.volume_up), onPressed: () {/* TODO */}),
                        title: Text('Diffusion ${i + 1}'),
                        subtitle: Text('Date: ${randomDate()} • Durée: ${10 + rnd.nextInt(50)} min'),
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
