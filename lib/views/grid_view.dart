// lib/screens/grid_view_screen.dart

import 'package:flutter/material.dart';

class GridItem {
  final String name;
  final String imageUrl;
  final String role;
  final Color color;

  const GridItem({
    required this.name,
    required this.imageUrl,
    required this.role,
    required this.color,
  });
}

const List<GridItem> gridItems = [
  GridItem(
    name: 'Alice',
    imageUrl: 'https://i.pravatar.cc/150?img=1',
    role: 'Designer',
    color: Color(0xFF1565C0),
  ),
  GridItem(
    name: 'Bob',
    imageUrl: 'https://i.pravatar.cc/150?img=3',
    role: 'Developer',
    color: Color(0xFF00897B),
  ),
  GridItem(
    name: 'Carol',
    imageUrl: 'https://i.pravatar.cc/150?img=5',
    role: 'Manager',
    color: Color(0xFFE53935),
  ),
  GridItem(
    name: 'David',
    imageUrl: 'https://i.pravatar.cc/150?img=7',
    role: 'Analyst',
    color: Color(0xFF8E24AA),
  ),
  GridItem(
    name: 'Eva',
    imageUrl: 'https://i.pravatar.cc/150?img=9',
    role: 'HR Lead',
    color: Color(0xFFF57C00),
  ),
  GridItem(
    name: 'Frank',
    imageUrl: 'https://i.pravatar.cc/150?img=11',
    role: 'DevOps',
    color: Color(0xFF0288D1),
  ),
  GridItem(
    name: 'Grace',
    imageUrl: 'https://i.pravatar.cc/150?img=13',
    role: 'Finance',
    color: Color(0xFF388E3C),
  ),
  GridItem(
    name: 'Henry',
    imageUrl: 'https://i.pravatar.cc/150?img=15',
    role: 'Marketing',
    color: Color(0xFFD81B60),
  ),
  GridItem(
    name: 'Ivy',
    imageUrl: 'https://i.pravatar.cc/150?img=17',
    role: 'Support',
    color: Color(0xFF5E35B1),
  ),
];

class GridViewScreen extends StatelessWidget {
  const GridViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        title: const Text(
          'Grid View',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                Icon(Icons.grid_view_rounded, color: Colors.white, size: 26),
                SizedBox(width: 12),
                Text(
                  '3 × 3 Card Grid — 9 Members',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // Grid
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                itemCount: gridItems.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, // 3 columns → 3x3
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.78,
                ),
                itemBuilder: (context, index) {
                  final item = gridItems[index];
                  return _GridCard(item: item);
                },
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _GridCard extends StatelessWidget {
  final GridItem item;
  const _GridCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Colored top accent
          Container(
            height: 6,
            decoration: BoxDecoration(
              color: item.color,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
            ),
          ),
          const SizedBox(height: 10),

          ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: Image.network(
              item.imageUrl,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: item.color.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: CircularProgressIndicator(
                      color: item.color,
                      strokeWidth: 2,
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                          : null,
                    ),
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return CircleAvatar(
                  radius: 30,
                  backgroundColor: item.color.withOpacity(0.15),
                  child: Text(
                    item.name[0],
                    style: TextStyle(
                      color: item.color,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                );
              },
            ),
          ),

          // Name
          Text(
            item.name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 3),

          // Role badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            decoration: BoxDecoration(
              color: item.color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              item.role,
              style: TextStyle(
                color: item.color,
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
