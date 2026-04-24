import 'package:flutter/material.dart';
import 'package:trinetra_lpg/core/theme/app_theme.dart';
import 'package:trinetra_lpg/core/widgets/glass_card.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:trinetra_lpg/features/auth/domain/repositories/auth_repository.dart';

class AgencyScreen extends StatefulWidget {
  const AgencyScreen({Key? key}) : super(key: key);

  @override
  State<AgencyScreen> createState() => _AgencyScreenState();
}

class _AgencyScreenState extends State<AgencyScreen> {
  String _userCompany = '';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchUserCompany();
  }

  Future<void> _fetchUserCompany() async {
    try {
      final user = AuthRepository().getCurrentUser();
      if (user != null) {
        final doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
        if (doc.exists && mounted) {
          setState(() {
            _userCompany = doc.data()?['company'] ?? 'Bharat Gas'; // Fallback for testing
            _isLoading = false;
          });
          return;
        }
      }
    } catch (e) {
      debugPrint("Error fetching company: $e");
    }
    if (mounted) {
      setState(() {
        _userCompany = 'Bharat Gas'; // Fallback if not logged in
        _isLoading = false;
      });
    }
  }

  List<Map<String, dynamic>> _getAgenciesForCompany() {
    if (_userCompany.contains('Indane')) {
      return [
        {'name': 'MahaLaxmi Indane', 'dist': '1.2 km', 'recommended': true, 'stock': '120 Cylinders'},
        {'name': 'City Indane Agency', 'dist': '3.4 km', 'recommended': false, 'stock': '15 Cylinders'},
        {'name': 'East Side Indane', 'dist': '5.2 km', 'recommended': false, 'stock': 'Out of Stock'},
      ];
    } else if (_userCompany.contains('HP Gas')) {
      return [
        {'name': 'RK HP Gas Center', 'dist': '2.1 km', 'recommended': true, 'stock': '45 Cylinders'},
        {'name': 'Metro HP Gas', 'dist': '4.0 km', 'recommended': false, 'stock': '80 Cylinders'},
      ];
    } else {
      // Default / Bharat Gas
      return [
        {'name': 'Shiv Bharat Gas Agency', 'dist': '1.5 km', 'recommended': true, 'stock': '200 Cylinders'},
        {'name': 'Om Bharat Gas', 'dist': '3.8 km', 'recommended': false, 'stock': '10 Cylinders'},
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppTheme.glassBackgroundGradient),
      child: SafeArea(
        child: Column(
          children: [
            // Top half: Map Placeholder
            Expanded(
              flex: 2,
              child: Container(
                margin: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(
                  child: Icon(Icons.map, size: 80, color: Colors.white54),
                ),
              ),
            ),
            
            // Bottom half: List of Agencies
            Expanded(
              flex: 3,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Nearby Agencies', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 15),
                    Expanded(
                      child: _isLoading 
                        ? const Center(child: CircularProgressIndicator(color: AppTheme.pastelGreen))
                        : ListView(
                            children: _getAgenciesForCompany().map((agency) {
                              return _buildAgencyCard(
                                agency['name'], 
                                agency['dist'], 
                                agency['recommended'],
                                agency['stock'],
                              );
                            }).toList(),
                          ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAgencyCard(String name, String dist, bool recommended, String stock) {
    final bool isOutOfStock = stock.toLowerCase().contains('out of stock');
    
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: GlassCard(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                    if (recommended) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(color: AppTheme.pastelGreen, borderRadius: BorderRadius.circular(5)),
                        child: const Text('Recommended', style: TextStyle(fontSize: 10, color: Colors.black, fontWeight: FontWeight.bold)),
                      )
                    ]
                  ],
                ),
                const SizedBox(height: 5),
                Text('Distance: $dist • Stock: $stock', style: TextStyle(color: isOutOfStock ? AppTheme.errorRed : Colors.white70, fontSize: 12, fontWeight: isOutOfStock ? FontWeight.bold : FontWeight.normal)),
              ],
            ),
            const Icon(Icons.directions, color: AppTheme.primaryBlue),
          ],
        ),
      ),
    );
  }
}
