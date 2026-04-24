import 'package:flutter/material.dart';
import 'package:trinetra_lpg/core/theme/app_theme.dart';
import 'package:trinetra_lpg/core/widgets/glass_card.dart';

class SosScreen extends StatelessWidget {
  const SosScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Emergency SOS', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.glassBackgroundGradient),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.warning_amber_rounded, color: AppTheme.errorRed, size: 80),
                const SizedBox(height: 20),
                const Text(
                  'Gas Leak Suspected?',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Please stay calm and follow the steps below to ensure your safety.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const SizedBox(height: 40),

                // Option 1: Call 1906
                GlassCard(
                  child: Column(
                    children: [
                      const Text('Option 1: Immediate Assistance', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 15),
                      ElevatedButton.icon(
                        onPressed: () {
                          // In a real app, this would use url_launcher to dial 'tel:1906'
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Calling 1906...')));
                        },
                        icon: const Icon(Icons.phone_in_talk, color: Colors.white),
                        label: const Text('CALL 1906 NOW', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.errorRed,
                          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Option 2: Guidelines dropdowns
                GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Option 2: Safety Guidelines', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 15),
                      _buildGuidelineTile(
                        '1. Do not panic',
                        'Stay calm. Do not turn on or off any electrical switches or appliances.',
                      ),
                      _buildGuidelineTile(
                        '2. Extinguish all flames',
                        'Put out any candles, incense sticks, or open flames immediately.',
                      ),
                      _buildGuidelineTile(
                        '3. Open doors and windows',
                        'Ventilate the area by opening all doors and windows to let the gas escape.',
                      ),
                      _buildGuidelineTile(
                        '4. Turn off the regulator',
                        'If safe to do so, turn off the LPG regulator valve on the cylinder.',
                      ),
                      _buildGuidelineTile(
                        '5. Evacuate the premises',
                        'Leave the house immediately and call the emergency number from outside.',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGuidelineTile(String title, String content) {
    return Theme(
      data: ThemeData.dark().copyWith(
        dividerColor: Colors.transparent,
      ),
      child: ExpansionTile(
        title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        iconColor: AppTheme.pastelOrange,
        collapsedIconColor: Colors.white54,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Text(content, style: const TextStyle(color: Colors.white70, fontSize: 14)),
          ),
        ],
      ),
    );
  }
}
