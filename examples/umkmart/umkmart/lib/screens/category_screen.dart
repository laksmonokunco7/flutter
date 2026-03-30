import 'package:flutter/material.dart';
import 'package:umkmart/models/product.dart';
import 'product_detail_screen.dart';

class CategoryScreen extends StatefulWidget {
  final String categoryName;
  final String categoryIcon;

  const CategoryScreen({
    super.key,
    required this.categoryName,
    required this.categoryIcon,
  });

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  String _selectedSort = 'Terbaru';
  RangeValues _priceRange = const RangeValues(0, 500000);
  double _minRating = 0;
  String? _selectedSubCategory;
  bool _showFilters = false;

  List<String> get _subCategories {
    switch (widget.categoryName) {
      case 'Kuliner':
        return ['Semua', 'Makanan Berat', 'Snack', 'Minuman', 'Kue & Roti'];
      case 'Fashion':
        return ['Semua', 'Pakaian Pria', 'Pakaian Wanita', 'Anak-anak', 'Aksesoris'];
      case 'Kerajinan':
        return ['Semua', 'Tas & Dompet', 'Dekorasi', 'Anyaman', 'Keramik'];
      case 'Jasa':
        return ['Semua', 'Jahit', 'Laundry', 'Catering', 'Service'];
      default:
        return ['Semua'];
    }
  }

  List<Product> get _categoryProducts {
    switch (widget.categoryName) {
      case 'Kuliner':
        return [
          Product(
            name: 'Nasi Goreng Spesial',
            price: 'Rp 25.000',
            image: '🍛',
            seller: 'Warung Pak Budi',
            rating: 4.8,
          ),
          Product(
            name: 'Sate Ayam',
            price: 'Rp 30.000',
            image: '🍢',
            seller: 'Sate Madura Asli',
            rating: 4.9,
          ),
          Product(
            name: 'Bakso Malang',
            price: 'Rp 20.000',
            image: '🍜',
            seller: 'Bakso Mbah Karno',
            rating: 4.7,
          ),
          Product(
            name: 'Es Teh Manis',
            price: 'Rp 5.000',
            image: '🧋',
            seller: 'Warung Bu Sari',
            rating: 4.5,
          ),
          Product(
            name: 'Martabak Manis',
            price: 'Rp 35.000',
            image: '🥞',
            seller: 'Martabak Gendut',
            rating: 4.8,
          ),
          Product(
            name: 'Kue Brownies',
            price: 'Rp 45.000',
            image: '🍰',
            seller: 'Toko Manis',
            rating: 4.9,
          ),
        ];
      case 'Fashion':
        return [
          Product(
            name: 'Batik Wanita',
            price: 'Rp 120.000',
            image: '👗',
            seller: 'Batik Sejahtera',
            rating: 4.7,
          ),
          Product(
            name: 'Kemeja Batik Pria',
            price: 'Rp 150.000',
            image: '👔',
            seller: 'Batik Nusantara',
            rating: 4.8,
          ),
          Product(
            name: 'Kaos Distro',
            price: 'Rp 75.000',
            image: '👕',
            seller: 'Distro Lokal',
            rating: 4.5,
          ),
          Product(
            name: 'Hijab Modern',
            price: 'Rp 55.000',
            image: '🧕',
            seller: 'Hijab Cantik',
            rating: 4.6,
          ),
          Product(
            name: 'Sepatu Kulit',
            price: 'Rp 250.000',
            image: '👞',
            seller: 'Leather Craft',
            rating: 4.9,
          ),
          Product(
            name: 'Topi Rajut',
            price: 'Rp 45.000',
            image: '🧢',
            seller: 'Rajut Ibu',
            rating: 4.4,
          ),
        ];
      case 'Kerajinan':
        return [
          Product(
            name: 'Tas Rotan Cantik',
            price: 'Rp 125.000',
            image: '🧺',
            seller: 'Crafta Home',
            rating: 4.8,
          ),
          Product(
            name: 'Dompet Kulit',
            price: 'Rp 85.000',
            image: '👛',
            seller: 'Leather Craft',
            rating: 4.7,
          ),
          Product(
            name: 'Vas Bunga Keramik',
            price: 'Rp 95.000',
            image: '🏺',
            seller: 'Keramik Indah',
            rating: 4.6,
          ),
          Product(
            name: 'Gantungan Kunci',
            price: 'Rp 15.000',
            image: '🔑',
            seller: 'Souvenir Cantik',
            rating: 4.5,
          ),
          Product(
            name: 'Lukisan Kanvas',
            price: 'Rp 200.000',
            image: '🖼️',
            seller: 'Seni Rupa',
            rating: 4.9,
          ),
          Product(
            name: 'Keranjang Anyaman',
            price: 'Rp 65.000',
            image: '🧺',
            seller: 'Anyaman Bambu',
            rating: 4.7,
          ),
        ];
      case 'Jasa':
        return [
          Product(
            name: 'Jasa Jahit Baju',
            price: 'Rp 50.000',
            image: '🪡',
            seller: 'Jahit Express',
            rating: 4.8,
          ),
          Product(
            name: 'Laundry Kiloan',
            price: 'Rp 8.000/kg',
            image: '🧺',
            seller: 'Laundry Bersih',
            rating: 4.7,
          ),
          Product(
            name: 'Catering Pesta',
            price: 'Rp 25.000/pax',
            image: '🍱',
            seller: 'Catering Mama',
            rating: 4.9,
          ),
          Product(
            name: 'Service AC',
            price: 'Rp 100.000',
            image: '❄️',
            seller: 'Teknik Sejuk',
            rating: 4.6,
          ),
          Product(
            name: 'Cuci Sepatu',
            price: 'Rp 25.000',
            image: '👟',
            seller: 'Clean Shoes',
            rating: 4.5,
          ),
          Product(
            name: 'Potong Rambut',
            price: 'Rp 30.000',
            image: '💇',
            seller: 'Barbershop Keren',
            rating: 4.7,
          ),
        ];
      default:
        return [];
    }
  }

  List<Product> get _filteredProducts {
    var products = _categoryProducts;

    // Filter by sub-category
    if (_selectedSubCategory != null && _selectedSubCategory != 'Semua') {
      // In real app, filter based on sub-category
    }

    // Filter by rating
    products = products.where((p) => p.rating >= _minRating).toList();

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
      case 'Terbaru':
      default:
        // Keep original order
        break;
    }

    return products;
  }

  int _extractPrice(String priceStr) {
    // Extract number from price string like "Rp 25.000"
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
                      Text(
                        widget.categoryIcon,
                        style: const TextStyle(fontSize: 28),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          widget.categoryName,
                          style: const TextStyle(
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
                  // Sub-categories
                  SizedBox(
                    height: 40,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _subCategories.length,
                      itemBuilder: (context, index) {
                        final subCat = _subCategories[index];
                        final isSelected = _selectedSubCategory == subCat ||
                            (_selectedSubCategory == null && subCat == 'Semua');
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Text(subCat),
                            selected: isSelected,
                            onSelected: (selected) {
                              setState(() {
                                _selectedSubCategory = selected ? subCat : 'Semua';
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
                      children: <double>[0.0, 3.0, 4.0, 4.5].map((rating) {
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
                                _selectedSubCategory = 'Semua';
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
                        return _buildProductCard(_filteredProducts[index]);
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
                'Terbaru',
                'Termurah',
                'Termahal',
                'Rating Tertinggi',
                'Terdekat',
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

  Widget _buildProductCard(Product product) {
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
                    // Badge
                    if (product.rating >= 4.8)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.orange,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            'HOT',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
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
                      Text(
                        '• ${product.seller}',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey.shade600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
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
