import 'package:flutter/material.dart';
import 'package:umkmart/models/product.dart';
import 'product_detail_screen.dart';

class BestSellingScreen extends StatefulWidget {
  const BestSellingScreen({super.key});

  @override
  State<BestSellingScreen> createState() => _BestSellingScreenState();
}

class _BestSellingScreenState extends State<BestSellingScreen> {
  String _selectedSort = 'Paling Laris';
  String _selectedCategory = 'Semua';
  RangeValues _priceRange = const RangeValues(0, 500000);
  double _minRating = 0;
  bool _showFilters = false;

  final List<String> _categories = [
    'Semua',
    'Kuliner',
    'Fashion',
    'Kerajinan',
    'Jasa',
  ];

  final List<Product> _allBestSellingProducts = [
    // Top Kuliner
    Product(
      name: 'Nasi Goreng Spesial',
      price: 'Rp 25.000',
      image: '🍛',
      seller: 'Warung Pak Budi',
      rating: 4.9,
    ),
    Product(
      name: 'Sate Ayam Premium',
      price: 'Rp 35.000',
      image: '🍢',
      seller: 'Sate Madura Asli',
      rating: 4.9,
    ),
    Product(
      name: 'Kue Brownies',
      price: 'Rp 45.000',
      image: '🍰',
      seller: 'Toko Manis',
      rating: 4.9,
    ),
    Product(
      name: 'Martabak Manis',
      price: 'Rp 40.000',
      image: '🥞',
      seller: 'Martabak Gendut',
      rating: 4.8,
    ),
    Product(
      name: 'Es Kopi Susu',
      price: 'Rp 15.000',
      image: '☕',
      seller: 'Kopi Nikmat',
      rating: 4.8,
    ),
    // Top Fashion
    Product(
      name: 'Batik Wanita Premium',
      price: 'Rp 150.000',
      image: '👗',
      seller: 'Batik Sejahtera',
      rating: 4.9,
    ),
    Product(
      name: 'Kemeja Batik Pria',
      price: 'Rp 175.000',
      image: '👔',
      seller: 'Batik Nusantara',
      rating: 4.8,
    ),
    Product(
      name: 'Sepatu Kulit Asli',
      price: 'Rp 280.000',
      image: '👞',
      seller: 'Leather Craft',
      rating: 4.9,
    ),
    Product(
      name: 'Hijab Satin',
      price: 'Rp 65.000',
      image: '🧕',
      seller: 'Hijab Cantik',
      rating: 4.7,
    ),
    // Top Kerajinan
    Product(
      name: 'Tas Rotan Premium',
      price: 'Rp 145.000',
      image: '🧺',
      seller: 'Crafta Home',
      rating: 4.8,
    ),
    Product(
      name: 'Dompet Kulit Handmade',
      price: 'Rp 95.000',
      image: '👛',
      seller: 'Leather Craft',
      rating: 4.8,
    ),
    Product(
      name: 'Lukisan Kanvas',
      price: 'Rp 250.000',
      image: '🖼️',
      seller: 'Seni Rupa',
      rating: 4.9,
    ),
    Product(
      name: 'Vas Keramik',
      price: 'Rp 110.000',
      image: '🏺',
      seller: 'Keramik Indah',
      rating: 4.7,
    ),
    // Top Jasa
    Product(
      name: 'Catering Pesta',
      price: 'Rp 30.000/pax',
      image: '🍱',
      seller: 'Catering Mama',
      rating: 4.9,
    ),
    Product(
      name: 'Jasa Jahit Baju',
      price: 'Rp 60.000',
      image: '🪡',
      seller: 'Jahit Express',
      rating: 4.8,
    ),
    Product(
      name: 'Laundry Premium',
      price: 'Rp 10.000/kg',
      image: '🧺',
      seller: 'Laundry Bersih',
      rating: 4.8,
    ),
    Product(
      name: 'Service AC Profesional',
      price: 'Rp 125.000',
      image: '❄️',
      seller: 'Teknik Sejuk',
      rating: 4.7,
    ),
  ];

  List<Product> get _filteredProducts {
    var products = _allBestSellingProducts;

    // Filter by category
    if (_selectedCategory != 'Semua') {
      // In real app, filter by category field
      // For now, we'll keep all products
    }

    // Filter by rating
    products = products.where((p) => p.rating >= _minRating).toList();

    // Filter by price range
    products = products.where((p) {
      int price = _extractPrice(p.price);
      return price >= _priceRange.start && price <= _priceRange.end;
    }).toList();

    // Sort
    switch (_selectedSort) {
      case 'Termurah':
        products.sort((a, b) {
          int priceA = _extractPrice(a.price);
          int priceB = _extractPrice(b.price);
          return priceA.compareTo(priceB);
        });
        break;
      case 'Termahal':
        products.sort((a, b) {
          int priceA = _extractPrice(a.price);
          int priceB = _extractPrice(b.price);
          return priceB.compareTo(priceA);
        });
        break;
      case 'Rating Tertinggi':
        products.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case 'Paling Laris':
      default:
        // Keep original order (already sorted by best selling)
        break;
    }

    return products;
  }

  int _extractPrice(String priceStr) {
    String numbers = priceStr.replaceAll(RegExp(r'[^0-9]'), '');
    return int.tryParse(numbers) ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Color(0xFF4CAF50),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        '🔥',
                        style: TextStyle(fontSize: 28),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Produk Terlaris',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.search, color: Colors.white),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Fitur pencarian'),
                              backgroundColor: Color(0xFF4CAF50),
                            ),
                          );
                        },
                      ),
                    ],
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
                            backgroundColor: Colors.white.withOpacity(0.9),
                            selectedColor: Colors.white,
                            labelStyle: TextStyle(
                              color: isSelected ? const Color(0xFF4CAF50) : Colors.grey.shade700,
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
            // Info Banner
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.orange.shade100,
                    Colors.orange.shade50,
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange.shade200),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.local_fire_department,
                    color: Colors.orange,
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Produk paling diminati minggu ini!',
                      style: TextStyle(
                        color: Colors.orange.shade900,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Filter & Sort Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              color: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        setState(() {
                          _showFilters = !_showFilters;
                        });
                      },
                      icon: const Icon(Icons.filter_list),
                      label: const Text('Filter'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF4CAF50),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _showSortBottomSheet(),
                      icon: const Icon(Icons.sort),
                      label: Text(_selectedSort),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF4CAF50),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Filter Panel
            if (_showFilters)
              Container(
                padding: const EdgeInsets.all(16),
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Rentang Harga',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    RangeSlider(
                      values: _priceRange,
                      min: 0,
                      max: 500000,
                      divisions: 50,
                      activeColor: const Color(0xFF4CAF50),
                      labels: RangeLabels(
                        'Rp ${(_priceRange.start / 1000).round()}K',
                        'Rp ${(_priceRange.end / 1000).round()}K',
                      ),
                      onChanged: (values) {
                        setState(() {
                          _priceRange = values;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Rating Minimum',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: <double>[0.0, 4.0, 4.5, 4.8].map((rating) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.star, size: 16, color: Colors.orange),
                                const SizedBox(width: 4),
                                Text(rating == 0.0 ? 'Semua' : '$rating+'),
                              ],
                            ),
                            selected: _minRating == rating,
                            onSelected: (selected) {
                              setState(() {
                                _minRating = rating;
                              });
                            },
                            selectedColor: const Color(0xFF4CAF50).withOpacity(0.2),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              setState(() {
                                _priceRange = const RangeValues(0, 500000);
                                _minRating = 0;
                                _selectedCategory = 'Semua';
                              });
                            },
                            child: const Text('Reset'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _showFilters = false;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF4CAF50),
                            ),
                            child: const Text('Terapkan'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            // Products Count
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Text(
                    '${_filteredProducts.length} Produk',
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            // Products Grid
            Expanded(
              child: _filteredProducts.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.inbox_outlined,
                            size: 80,
                            color: Colors.grey.shade400,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Tidak ada produk',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.all(16),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.75,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      itemCount: _filteredProducts.length,
                      itemBuilder: (context, index) {
                        return _buildProductCard(_filteredProducts[index], index + 1);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void _showSortBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Urutkan Berdasarkan',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ...[
                'Paling Laris',
                'Termurah',
                'Termahal',
                'Rating Tertinggi',
              ].map((sort) {
                return RadioListTile<String>(
                  title: Text(sort),
                  value: sort,
                  groupValue: _selectedSort,
                  activeColor: const Color(0xFF4CAF50),
                  onChanged: (value) {
                    setState(() {
                      _selectedSort = value!;
                    });
                    Navigator.pop(context);
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProductCard(Product product, int rank) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailScreen(product: product),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12),
                  ),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Text(
                        product.image,
                        style: const TextStyle(fontSize: 56),
                      ),
                    ),
                    // Ranking Badge
                    if (rank <= 3)
                      Positioned(
                        top: 8,
                        left: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: rank == 1
                                ? Colors.amber
                                : rank == 2
                                    ? Colors.grey.shade400
                                    : Colors.orange.shade300,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.emoji_events,
                                color: Colors.white,
                                size: 14,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                '#$rank',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    // Best Seller Badge
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'BEST',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Product Info
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.price,
                    style: const TextStyle(
                      color: Color(0xFF4CAF50),
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: Colors.orange,
                        size: 14,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        product.rating.toString(),
                        style: const TextStyle(fontSize: 11),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          '• ${product.seller}',
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey.shade600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
