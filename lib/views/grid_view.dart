import 'package:flutter/material.dart';

class GridItem {
  final String name;
  final String imageUrl;

  const GridItem({required this.name, required this.imageUrl});
}

class GridViewScreen extends StatelessWidget {
  const GridViewScreen({super.key});

  static const List<GridItem> items = [
    GridItem(name: 'Apple', imageUrl: 'https://via.placeholder.com/150/FF0000/FFFFFF?text=Apple'),
    GridItem(name: 'Banana', imageUrl: 'https://via.placeholder.com/150/FFFF00/000000?text=Banana'),
    GridItem(name: 'Cherry', imageUrl: 'https://via.placeholder.com/150/8B0000/FFFFFF?text=Cherry'),
    GridItem(name: 'Date', imageUrl: 'https://via.placeholder.com/150/8B4513/FFFFFF?text=Date'),
    GridItem(name: 'Elderberry', imageUrl: 'https://via.placeholder.com/150/4B0082/FFFFFF?text=Elder'),
    GridItem(name: 'Fig', imageUrl: 'https://via.placeholder.com/150/800080/FFFFFF?text=Fig'),
    GridItem(name: 'Grape', imageUrl: 'https://via.placeholder.com/150/800080/FFFFFF?text=Grape'),
    GridItem(name: 'Honeydew', imageUrl: 'https://via.placeholder.com/150/ADFF2F/000000?text=Honeydew'),
    GridItem(name: 'Kiwi', imageUrl: 'https://via.placeholder.com/150/228B22/FFFFFF?text=Kiwi'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GridView Screen'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.count(
          crossAxisCount: 3,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.8,
          children: items.map((item) {
            return Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                      child: Image.network(
                        item.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey.shade200,
                            child: const Icon(
                              Icons.broken_image,
                              size: 40,
                              color: Colors.grey,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      item.name,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
