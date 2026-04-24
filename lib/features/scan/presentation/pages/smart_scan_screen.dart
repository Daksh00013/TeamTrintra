import 'package:flutter/material.dart';
import 'package:trinetra_lpg/core/theme/app_theme.dart';
import 'package:trinetra_lpg/core/widgets/glass_card.dart';
import 'package:trinetra_lpg/core/widgets/glass_button.dart';

class SmartScanScreen extends StatefulWidget {
  const SmartScanScreen({Key? key}) : super(key: key);

  @override
  State<SmartScanScreen> createState() => _SmartScanScreenState();
}

class _SmartScanScreenState extends State<SmartScanScreen> {
  bool _isScanning = true;

  @override
  void initState() {
    super.initState();
    // Simulate scan delay
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) setState(() => _isScanning = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Smart Cylinder Scan', style: TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          // Simulated Camera Background
          Container(
            color: Colors.black87,
            child: const Center(
              child: Icon(Icons.camera_alt, color: Colors.white24, size: 100),
            ),
          ),
          
          // Scanner Overlay
          if (_isScanning)
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 250,
                    height: 250,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppTheme.pastelGreen, width: 2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  const SizedBox(height: 30),
                  const CircularProgressIndicator(color: AppTheme.pastelGreen),
                  const SizedBox(height: 15),
                  const Text('Scanning Cylinder...', style: TextStyle(color: Colors.white, fontSize: 18)),
                ],
              ),
            ),

          // Result Overlay
          if (!_isScanning)
            Positioned(
              bottom: 40,
              left: 20,
              right: 20,
              child: GlassCard(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.check_circle, color: AppTheme.pastelGreen, size: 30),
                        SizedBox(width: 10),
                        Text('Scan Complete!', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 20),
                    _buildInfoRow('Current Gas Level', '28%'),
                    _buildInfoRow('Days Left (Predicted)', '4 Days'),
                    _buildInfoRow('Last Scanned', 'Today, 10:45 AM'),
                    const SizedBox(height: 25),
                    GlassButton(
                      label: 'BOOK REFILL NOW',
                      onPressed: () {
                        // In a real app, might navigate directly to booking
                        Navigator.pop(context);
                      },
                    )
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 16)),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
