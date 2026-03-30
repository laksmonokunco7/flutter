import 'package:flutter/material.dart';

class MapViewScreen extends StatefulWidget {
  const MapViewScreen({super.key});

  @override
  State<MapViewScreen> createState() => _MapViewScreenState();
}

class _MapViewScreenState extends State<MapViewScreen> {
  double _currentRadius = 3.0; // km
  String _selectedCategory = 'Semua';
  
  final List<String> _categories = [
    'Semua',
    'Kuliner',
    'Fashion',
    'Kerajinan',
    'Jasa',
  ];

  // Simulated UMKM locations
  final List<Map<String, dynamic>> _umkmLocations = [
    {
      'name': 'Warung Bu Sinta',
      'category': 'Kuliner',
      'lat': -7.9666,
      'lng': 112.6326,
      'distance': 0.5,
      'icon': '🍜',
      'rating': 4.8,
      'isOpen': true,
    },
    {
      'name': 'Batik Asli Jawa',
      'category': 'Fashion',
      'lat': -7.9700,
      'lng': 112.6340,
      'distance': 1.2,
      'icon': '👗',
      'rating': 4.7,
      'isOpen': true,
    },
    {
      'name': 'Kerajinan Bambu',
      'category': 'Kerajinan',
      'lat': -7.9650,
      'lng': 112.6380,
      'distance': 2.1,
      'icon': '🧺',
      'rating': 4.9,
      'isOpen': false,
    },
    {
      'name': 'Kopi Nusantara',
      'category': 'Kuliner',
      'lat': -7.9680,
      'lng': 112.6300,
      'distance': 0.8,
      'icon': '☕',
      'rating': 4.6,
      'isOpen': true,
    },
    {
      'name': 'Sepatu Kulit Handmade',
      'category': 'Fashion',
      'lat': -7.9720,
      'lng': 112.6360,
      'distance': 2.5,
      'icon': '👞',
      'rating': 4.8,
      'isOpen': true,
    },
  ];

  Map<String, dynamic>? _selectedUmkm;

  List<Map<String, dynamic>> get _filteredUmkm {
    return _umkmLocations.where((umkm) {
      final inRadius = umkm['distance'] <= _currentRadius;
      final matchCategory = _selectedCategory == 'Semua' || 
                           umkm['category'] == _selectedCategory;
      return inRadius && matchCategory;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Map Placeholder (In real app, use Google Maps or another map provider)
          _buildMapPlaceholder(),

          // Top Bar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Container(
                margin: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Search Bar
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.arrow_back),
                            onPressed: () => Navigator.pop(context),
                          ),
                          Expanded(
                            child: TextField(
                              decoration: const InputDecoration(
                                hintText: 'Cari UMKM terdekat...',
                                border: InputBorder.none,
                              ),
                              onTap: () {
                                // Open search screen
                              },
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.my_location, color: Color(0xFF4CAF50)),
                            onPressed: () {
                              // Center to user location
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    
                    // Category Filter
                    SizedBox(
                      height: 40,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: _categories.length,
                        itemBuilder: (context, index) {
                          final category = _categories[index];
                          final isSelected = _selectedCategory == category;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: FilterChip(
                              label: Text(category),
                              selected: isSelected,
                              onSelected: (selected) {
                                setState(() {
                                  _selectedCategory = category;
                                });
                              },
                              backgroundColor: Colors.white,
                              selectedColor: const Color(0xFF4CAF50),
                              labelStyle: TextStyle(
                                color: isSelected ? Colors.white : Colors.black87,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Radius Control
          Positioned(
            right: 16,
            top: MediaQuery.of(context).padding.top + 140,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Icon(Icons.radar, color: Color(0xFF4CAF50)),
                  const SizedBox(height: 8),
                  Text(
                    '${_currentRadius.toInt()}km',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 150,
                    child: RotatedBox(
                      quarterTurns: 3,
                      child: Slider(
                        value: _currentRadius,
                        min: 1,
                        max: 10,
                        divisions: 9,
                        activeColor: const Color(0xFF4CAF50),
                        onChanged: (value) {
                          setState(() {
                            _currentRadius = value;
                          });
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // UMKM Counter
          Positioned(
            top: MediaQuery.of(context).padding.top + 140,
            left: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF4CAF50),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.store, color: Colors.white, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    '${_filteredUmkm.length} UMKM Ditemukan',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom Sheet with UMKM List
          _buildBottomSheet(),

          // Selected UMKM Detail (if any)
          if (_selectedUmkm != null) _buildSelectedUmkmCard(),
        ],
      ),
    );
  }

  Widget _buildMapPlaceholder() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.grey.shade200,
            Colors.grey.shade300,
          ],
        ),
      ),
      child: Stack(
        children: [
          // Grid lines to simulate map
          ...List.generate(20, (i) {
            return Positioned(
              top: i * 50.0,
              left: 0,
              right: 0,
              child: Container(
                height: 1,
                color: Colors.grey.shade400,
              ),
            );
          }),
          ...List.generate(10, (i) {
            return Positioned(
              left: i * 50.0,
              top: 0,
              bottom: 0,
              child: Container(
                width: 1,
                color: Colors.grey.shade400,
              ),
            );
          }),
          
          // UMKM Markers
          ..._filteredUmkm.map((umkm) {
            // Simulate position based on distance
            final random = umkm['distance'] * 30;
            final top = 200.0 + random * 5;
            final left = 100.0 + random * 8;
            
            return Positioned(
              top: top,
              left: left,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedUmkm = umkm;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _selectedUmkm == umkm 
                        ? const Color(0xFF4CAF50)
                        : Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF4CAF50),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: Text(
                    umkm['icon'],
                    style: const TextStyle(fontSize: 24),
                  ),
                ),
              ),
            );
          }),

          // User Location Marker
          const Positioned(
            top: 300,
            left: 180,
            child: Icon(
              Icons.my_location,
              color: Color(0xFF2196F3),
              size: 40,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSheet() {
    return DraggableScrollableSheet(
      initialChildSize: 0.15,
      minChildSize: 0.15,
      maxChildSize: 0.6,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(0, -2),
              ),
            ],
          ),
          child: Column(
            children: [
              // Handle
              Container(
                margin: const EdgeInsets.symmetric(vertical: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              
              // Title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'UMKM Terdekat',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text('Lihat Semua'),
                    ),
                  ],
                ),
              ),

              // UMKM List
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: _filteredUmkm.length,
                  itemBuilder: (context, index) {
                    final umkm = _filteredUmkm[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _selectedUmkm == umkm 
                              ? const Color(0xFF4CAF50)
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: ListTile(
                        onTap: () {
                          setState(() {
                            _selectedUmkm = umkm;
                          });
                        },
                        leading: Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: Text(
                              umkm['icon'],
                              style: const TextStyle(fontSize: 28),
                            ),
                          ),
                        ),
                        title: Text(
                          umkm['name'],
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(Icons.star, size: 14, color: Colors.amber),
                                const SizedBox(width: 4),
                                Text(
                                  umkm['rating'].toString(),
                                  style: const TextStyle(fontSize: 12),
                                ),
                                const SizedBox(width: 12),
                                Icon(Icons.location_on, 
                                    size: 14, 
                                    color: Colors.grey.shade600),
                                const SizedBox(width: 4),
                                Text(
                                  '${umkm['distance']} km',
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          ],
                        ),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: umkm['isOpen']
                                ? Colors.green.withOpacity(0.1)
                                : Colors.red.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            umkm['isOpen'] ? 'Buka' : 'Tutup',
                            style: TextStyle(
                              color: umkm['isOpen'] ? Colors.green : Colors.red,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSelectedUmkmCard() {
    if (_selectedUmkm == null) return const SizedBox();

    return Positioned(
      bottom: 200,
      left: 16,
      right: 16,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      _selectedUmkm!['icon'],
                      style: const TextStyle(fontSize: 32),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _selectedUmkm!['name'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.star, size: 16, color: Colors.amber),
                          const SizedBox(width: 4),
                          Text(
                            _selectedUmkm!['rating'].toString(),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            _selectedUmkm!['category'],
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    setState(() {
                      _selectedUmkm = null;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.directions, size: 18),
                    label: const Text('Arah'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF4CAF50),
                      side: const BorderSide(color: Color(0xFF4CAF50)),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.info_outline, size: 18),
                    label: const Text('Detail'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4CAF50),
                      foregroundColor: Colors.white,
                      elevation: 0,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
