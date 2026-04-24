import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:trinetra_lpg/core/theme/app_theme.dart';
import 'package:trinetra_lpg/core/widgets/glass_card.dart';
import 'package:trinetra_lpg/features/home/presentation/pages/main_scaffold.dart';

class DeliveryTrackingPage extends StatefulWidget {
  const DeliveryTrackingPage({Key? key}) : super(key: key);

  @override
  State<DeliveryTrackingPage> createState() => _DeliveryTrackingPageState();
}

class _DeliveryTrackingPageState extends State<DeliveryTrackingPage> {
  final Completer<GoogleMapController> _controller = Completer<GoogleMapController>();
  final bool _hasActiveBooking = false;

  // Mock locations for demo purposes
  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(28.7041, 77.1025), // New Delhi mock
    zoom: 14.4746,
  );

  static const LatLng _deliveryAgentLocation = LatLng(28.7081, 77.1005);
  static const LatLng _userLocation = LatLng(28.7001, 77.1055);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _hasActiveBooking ? _buildTrackingView() : _buildNoBookingView(),
    );
  }

  Widget _buildNoBookingView() {
    return Container(
      decoration: const BoxDecoration(gradient: AppTheme.glassBackgroundGradient),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: GlassCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.local_shipping_outlined, size: 80, color: Colors.white54),
                const SizedBox(height: 20),
                const Text(
                  'No Current Booking Yet',
                  style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const Text(
                  'You do not have any active LPG cylinder bookings right now.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {
                    // Pop the tracking screen
                    Navigator.pop(context);
                    // Switch to the Booking tab (index 2)
                    mainScaffoldKey.currentState?.switchTab(2);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.pastelOrange,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  child: const Text('Book Now', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTrackingView() {
    return Stack(
      children: [
          // The Google Map
          GoogleMap(
            mapType: MapType.normal,
            initialCameraPosition: _initialPosition,
            markers: {
              Marker(
                markerId: const MarkerId('agent'),
                position: _deliveryAgentLocation,
                infoWindow: const InfoWindow(title: 'Delivery Agent'),
                icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueCyan),
              ),
              Marker(
                markerId: const MarkerId('home'),
                position: _userLocation,
                infoWindow: const InfoWindow(title: 'Your Home'),
                icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueViolet),
              ),
            },
            onMapCreated: (GoogleMapController controller) {
              if (!_controller.isCompleted) {
                _controller.complete(controller);
              }
            },
          ),
          
          // Bottom Glass UI for details
          Positioned(
            left: 20,
            right: 20,
            bottom: 30,
            child: GlassCard(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Delivery Status: Out for delivery',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  LinearProgressIndicator(
                    value: 0.7,
                    backgroundColor: Colors.white.withValues(alpha: 0.2),
                    color: AppTheme.cyanBright,
                  ),
                  const SizedBox(height: 20),
                  const Row(
                    children: [
                      CircleAvatar(
                        radius: 25,
                        backgroundColor: AppTheme.primaryBlue,
                        child: Icon(Icons.delivery_dining, color: Colors.white),
                      ),
                      SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Rahul Kumar',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Agent ID: 884-V',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'ETA',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            '15 Mins',
                            style: TextStyle(
                              color: AppTheme.cyanBright,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      );
  }
}
