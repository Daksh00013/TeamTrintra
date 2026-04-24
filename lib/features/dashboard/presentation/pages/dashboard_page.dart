import 'package:flutter/material.dart';
import 'package:trinetra_lpg/core/theme/app_theme.dart';
import 'package:trinetra_lpg/core/widgets/glass_card.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:trinetra_lpg/features/auth/domain/repositories/auth_repository.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({Key? key}) : super(key: key);

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  bool _hasScannedCylinder = true;
  String _lastScannedDate = '18 Apr 2026';
  String _userType = 'Personal';

  @override
  void initState() {
    super.initState();
    _fetchUserData();
  }

  Future<void> _fetchUserData() async {
    try {
      final user = AuthRepository().getCurrentUser();
      if (user != null) {
        final doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
        if (doc.exists && mounted) {
          setState(() {
            _userType = doc.data()?['userType'] ?? 'Personal';
          });
        }
      }
    } catch (e) {
      debugPrint("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppTheme.glassBackgroundGradient),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 20),
              _buildEmergencyCard(),
              const SizedBox(height: 20),
              if (_hasScannedCylinder && _userType != 'Commercial') ...[
                _buildMainGasCard(),
                const SizedBox(height: 20),
              ],
              _buildStatusRow(),
              const SizedBox(height: 20),
              const Text('Quick Actions', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 15),
              _buildQuickActions(context),
              const SizedBox(height: 20),
              _buildPPPInfo(),
              const SizedBox(height: 80), // spacer for bottom nav
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hi Daksh 👋', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
            Text('Welcome to GasSathi', style: TextStyle(fontSize: 14, color: Colors.white70)),
          ],
        ),
          Stack(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, '/notifications');
                },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.notifications_none, color: Colors.white),
                ),
              ),
            Positioned(
              right: 2,
              top: 2,
              child: Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(color: AppTheme.errorRed, shape: BoxShape.circle),
              ),
            ),
          ],
        )
      ],
    );
  }

  Widget _buildEmergencyCard() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppTheme.errorRed.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppTheme.errorRed.withValues(alpha: 0.5)),
      ),
      child: Row(
        children: [
          const Icon(Icons.warning_amber_rounded, color: AppTheme.errorRed, size: 30),
          const SizedBox(width: 15),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Gas Leak Suspected?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                Text('Tap here to trigger emergency response', style: TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/sos');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorRed,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            ),
            child: const Text('SOS', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
          )
        ],
      ),
    );
  }

  Widget _buildMainGasCard() {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Cylinder Status', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Gas Level', style: TextStyle(color: Colors.white70, fontSize: 14)),
                    const SizedBox(height: 5),
                    const Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text('35', style: TextStyle(color: AppTheme.pastelOrange, fontSize: 42, fontWeight: FontWeight.bold)),
                        Text('%', style: TextStyle(color: AppTheme.pastelOrange, fontSize: 24, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 15),
                    const Text('Estimated days left', style: TextStyle(color: Colors.white70, fontSize: 14)),
                    const SizedBox(height: 5),
                    const Text('3 Days', style: TextStyle(color: AppTheme.errorRed, fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 15),
                    const Text('Last Scanned', style: TextStyle(color: Colors.white70, fontSize: 12)),
                    const SizedBox(height: 2),
                    Text(_lastScannedDate, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              // Right Column: Cylinder Visual
              _buildCylinderVisual(0.35),
            ],
          ),
          const SizedBox(height: 20),
          // Segmented Progress Bar
          Row(
            children: [
              Expanded(
                flex: 35,
                child: Container(
                  height: 6,
                  decoration: BoxDecoration(color: AppTheme.pastelOrange, borderRadius: BorderRadius.circular(3)),
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                flex: 30,
                child: Container(
                  height: 6,
                  decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(3)),
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                flex: 35,
                child: Container(
                  height: 6,
                  decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(3)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCylinderVisual(double fillPercentage) {
    return SizedBox(
      width: 80,
      height: 140,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Neck of the cylinder
          Positioned(
            top: 0,
            child: Column(
              children: [
                Container(
                  width: 35,
                  height: 6,
                  decoration: BoxDecoration(
                    color: Colors.white54,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                Container(
                  width: 20,
                  height: 14,
                  color: Colors.white30,
                ),
              ],
            ),
          ),
          // Main cylinder body (empty part)
          Container(
            width: 70,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white30, width: 2),
            ),
          ),
          // Fill level (liquid)
          ClipRRect(
            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(18)),
            child: Container(
              width: 66,
              height: 116 * fillPercentage,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.pastelOrange, Colors.orange.shade800],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusRow() {
    return GlassCard(
      child: _buildInnerStatusRow(Icons.history, 'Last Booked', '15 Apr 2026', AppTheme.primaryBlue),
    );
  }

  Widget _buildInnerStatusRow(IconData icon, String title, String date, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 10),
            Text(title, style: const TextStyle(color: Colors.white70, fontSize: 14)),
          ],
        ),
        Text(date, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildActionBtn(context, Icons.qr_code_scanner, 'Scan', AppTheme.pastelGreen, () async {
          await Navigator.pushNamed(context, '/scan');
          if (mounted) {
            setState(() {
              _hasScannedCylinder = true;
              // Format current time
              final now = DateTime.now();
              final timeString = '${now.hour > 12 ? now.hour - 12 : (now.hour == 0 ? 12 : now.hour)}:${now.minute.toString().padLeft(2, '0')} ${now.hour >= 12 ? 'PM' : 'AM'}';
              _lastScannedDate = 'Today at $timeString';
            });
          }
        }),
        _buildActionBtn(context, Icons.local_shipping, 'Track', AppTheme.pastelOrange, () {
          Navigator.pushNamed(context, '/tracking');
        }),
      ],
    );
  }

  Widget _buildActionBtn(BuildContext context, IconData icon, String label, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: color.withValues(alpha: 0.5), width: 1.5),
            ),
            child: Icon(icon, color: color, size: 30),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildPPPInfo() {
    return GlassCard(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: AppTheme.pastelGreen.withValues(alpha: 0.2), shape: BoxShape.circle),
            child: const Icon(Icons.family_restroom, color: AppTheme.pastelGreen),
          ),
          const SizedBox(width: 15),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('PPP Linked Info', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              Text('Family Size: 4 • Allotted: 12/yr', style: TextStyle(color: Colors.white70, fontSize: 12)),
            ],
          )
        ],
      ),
    );
  }
}
