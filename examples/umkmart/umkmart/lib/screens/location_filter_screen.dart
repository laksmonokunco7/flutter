import 'package:flutter/material.dart';

class LocationFilterScreen extends StatefulWidget {
  const LocationFilterScreen({super.key});

  @override
  State<LocationFilterScreen> createState() => _LocationFilterScreenState();
}

class _LocationFilterScreenState extends State<LocationFilterScreen> {
  String? _selectedProvinsi;
  String? _selectedKabupaten;
  String? _selectedKecamatan;
  String? _selectedKelurahan;

  final Map<String, Map<String, Map<String, List<String>>>> _locationData = {
    'Jawa Timur': {
      'Kota Malang': {
        'Lowokwaru': ['Dinoyo', 'Ketawanggede', 'Lowokwaru', 'Merjosari', 'Tunjungsekar'],
        'Blimbing': ['Arjosari', 'Balearjosari', 'Blimbing', 'Bunulrejo', 'Jodipan'],
        'Klojen': ['Bareng', 'Gadang', 'Kauman', 'Kasin', 'Klojen'],
        'Sukun': ['Bandungrejosari', 'Bandulan', 'Bakalan Krajan', 'Ciptomulyo', 'Gadang'],
        'Kedungkandang': ['Arjowinangun', 'Bumiayu', 'Cemorokandang', 'Kedungkandang', 'Kotalama'],
      },
      'Kota Surabaya': {
        'Gubeng': ['Airlangga', 'Baratajaya', 'Gubeng', 'Kertajaya', 'Mojo'],
        'Tegalsari': ['Dr. Sutomo', 'Kedungdoro', 'Keputran', 'Tegalsari', 'Wonorejo'],
        'Genteng': ['Embong Kaliasin', 'Genteng', 'Kapasari', 'Ketabang', 'Peneleh'],
      },
      'Kota Batu': {
        'Batu': ['Ngaglik', 'Oro-oro Ombo', 'Sisir', 'Songgokerto', 'Temas'],
        'Junrejo': ['Beji', 'Dadaprejo', 'Junrejo', 'Mojorejo', 'Pendem'],
        'Bumiaji': ['Bulukerto', 'Bumiaji', 'Giripurno', 'Gunungsari', 'Pandanrejo'],
      },
    },
    'DKI Jakarta': {
      'Jakarta Selatan': {
        'Kebayoran Baru': ['Cipete Selatan', 'Gandaria Selatan', 'Gunung', 'Kramat Pela', 'Petogogan'],
        'Tebet': ['Bukit Duri', 'Kebon Baru', 'Manggarai', 'Manggarai Selatan', 'Tebet Barat'],
      },
    },
  };

  List<String> get _provinsiList => _locationData.keys.toList();
  
  List<String> get _kabupatenList => 
      _selectedProvinsi != null 
          ? _locationData[_selectedProvinsi]!.keys.toList()
          : [];
  
  List<String> get _kecamatanList =>
      _selectedKabupaten != null && _selectedProvinsi != null
          ? _locationData[_selectedProvinsi]![_selectedKabupaten]!.keys.toList()
          : [];
  
  List<String> get _kelurahanList =>
      _selectedKecamatan != null && 
      _selectedKabupaten != null && 
      _selectedProvinsi != null
          ? _locationData[_selectedProvinsi]![_selectedKabupaten]![_selectedKecamatan]!
          : [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text('Pilih Lokasi'),
        backgroundColor: const Color(0xFF4CAF50),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _selectedProvinsi = null;
                _selectedKabupaten = null;
                _selectedKecamatan = null;
                _selectedKelurahan = null;
              });
            },
            child: const Text(
              'Reset',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Current Selection Preview
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Color(0xFF4CAF50),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Lokasi Terpilih',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _getSelectedLocationText(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // Quick Actions
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      // Request location permission and use current location
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Menggunakan lokasi saat ini...'),
                          backgroundColor: Color(0xFF4CAF50),
                        ),
                      );
                    },
                    icon: const Icon(Icons.my_location),
                    label: const Text('Lokasi Saya'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF4CAF50),
                      side: const BorderSide(color: Color(0xFF4CAF50)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      // Show recent searches
                    },
                    icon: const Icon(Icons.history),
                    label: const Text('Riwayat'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF4CAF50),
                      side: const BorderSide(color: Color(0xFF4CAF50)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Location Hierarchy Selection
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Provinsi
                _buildLocationCard(
                  title: 'Provinsi',
                  icon: Icons.map,
                  selectedValue: _selectedProvinsi,
                  items: _provinsiList,
                  onTap: () => _showLocationSheet(
                    'Pilih Provinsi',
                    _provinsiList,
                    (value) {
                      setState(() {
                        _selectedProvinsi = value;
                        _selectedKabupaten = null;
                        _selectedKecamatan = null;
                        _selectedKelurahan = null;
                      });
                    },
                  ),
                ),

                // Kabupaten/Kota
                if (_selectedProvinsi != null) ...[
                  const SizedBox(height: 12),
                  _buildLocationCard(
                    title: 'Kabupaten/Kota',
                    icon: Icons.location_city,
                    selectedValue: _selectedKabupaten,
                    items: _kabupatenList,
                    onTap: () => _showLocationSheet(
                      'Pilih Kabupaten/Kota',
                      _kabupatenList,
                      (value) {
                        setState(() {
                          _selectedKabupaten = value;
                          _selectedKecamatan = null;
                          _selectedKelurahan = null;
                        });
                      },
                    ),
                  ),
                ],

                // Kecamatan
                if (_selectedKabupaten != null) ...[
                  const SizedBox(height: 12),
                  _buildLocationCard(
                    title: 'Kecamatan',
                    icon: Icons.place,
                    selectedValue: _selectedKecamatan,
                    items: _kecamatanList,
                    onTap: () => _showLocationSheet(
                      'Pilih Kecamatan',
                      _kecamatanList,
                      (value) {
                        setState(() {
                          _selectedKecamatan = value;
                          _selectedKelurahan = null;
                        });
                      },
                    ),
                  ),
                ],

                // Kelurahan
                if (_selectedKecamatan != null) ...[
                  const SizedBox(height: 12),
                  _buildLocationCard(
                    title: 'Kelurahan',
                    icon: Icons.home,
                    selectedValue: _selectedKelurahan,
                    items: _kelurahanList,
                    onTap: () => _showLocationSheet(
                      'Pilih Kelurahan',
                      _kelurahanList,
                      (value) {
                        setState(() {
                          _selectedKelurahan = value;
                        });
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),

          // Apply Button
          if (_selectedKelurahan != null)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context, {
                    'provinsi': _selectedProvinsi,
                    'kabupaten': _selectedKabupaten,
                    'kecamatan': _selectedKecamatan,
                    'kelurahan': _selectedKelurahan,
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4CAF50),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Terapkan Filter Lokasi',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildLocationCard({
    required String title,
    required IconData icon,
    required String? selectedValue,
    required List<String> items,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: items.isEmpty ? null : onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selectedValue != null 
                ? const Color(0xFF4CAF50)
                : Colors.grey.shade300,
            width: selectedValue != null ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: selectedValue != null
                    ? const Color(0xFF4CAF50).withOpacity(0.1)
                    : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: selectedValue != null
                    ? const Color(0xFF4CAF50)
                    : Colors.grey.shade600,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    selectedValue ?? 'Pilih $title',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: selectedValue != null 
                          ? Colors.black87
                          : Colors.grey.shade400,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: items.isEmpty ? Colors.grey.shade300 : Colors.grey.shade600,
            ),
          ],
        ),
      ),
    );
  }

  String _getSelectedLocationText() {
    if (_selectedKelurahan != null) {
      return '$_selectedKelurahan, $_selectedKecamatan';
    } else if (_selectedKecamatan != null) {
      return '$_selectedKecamatan, $_selectedKabupaten';
    } else if (_selectedKabupaten != null) {
      return '$_selectedKabupaten, $_selectedProvinsi';
    } else if (_selectedProvinsi != null) {
      return _selectedProvinsi!;
    }
    return 'Belum ada lokasi dipilih';
  }

  void _showLocationSheet(
    String title,
    List<String> items,
    Function(String) onSelect,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.7,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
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
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),

              // Search
              Padding(
                padding: const EdgeInsets.all(20),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Cari $title...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                  ),
                  onChanged: (value) {
                    // Implement search
                  },
                ),
              ),

              // List
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return ListTile(
                      title: Text(item),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        onSelect(item);
                        Navigator.pop(context);
                      },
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
}
