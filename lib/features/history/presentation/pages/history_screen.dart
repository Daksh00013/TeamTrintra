import 'package:flutter/material.dart';
import 'package:trinetra_lpg/core/theme/app_theme.dart';
import 'package:trinetra_lpg/core/widgets/glass_card.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Container(
        decoration: const BoxDecoration(gradient: AppTheme.glassBackgroundGradient),
        child: SafeArea(
          child: Column(
            children: [
              const TabBar(
                indicatorColor: AppTheme.pastelGreen,
                tabs: [
                  Tab(text: 'Past Bookings'),
                  Tab(text: 'AI Calendar'),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    _buildHistoryList(),
                    _buildAICalendar(),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHistoryList() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const GlassCard(
          child: Column(
            children: [
              Row(
                children: [
                  Icon(Icons.insights, color: AppTheme.pastelOrange),
                  SizedBox(width: 10),
                  Text('Smart Suggestion', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                ],
              ),
              SizedBox(height: 10),
              Text('Based on your usage, we recommend booking your next refill on 12th Oct.', style: TextStyle(color: Colors.white70)),
            ],
          ),
        ),
        const SizedBox(height: 20),
        _buildHistoryItem('Delivered', '12 Sept 2023', '₹903.00'),
        _buildHistoryItem('Delivered', '05 Aug 2023', '₹903.00'),
        _buildHistoryItem('Delivered', '28 Jun 2023', '₹903.00'),
      ],
    );
  }

  Widget _buildHistoryItem(String status, String date, String price) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(status, style: const TextStyle(color: AppTheme.pastelGreen, fontWeight: FontWeight.bold)),
              Text(date, style: const TextStyle(color: Colors.white70)),
            ],
          ),
          Text(price, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildAICalendar() {
    return const Center(
      child: Text('Calendar View UI Placeholder\n(Shows predicted dates)', textAlign: TextAlign.center, style: TextStyle(color: Colors.white)),
    );
  }
}
