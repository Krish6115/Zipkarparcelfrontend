import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:user_side/core/theme/app_theme.dart';
import 'package:user_side/core/widgets/section_card.dart';
import 'package:user_side/features/delivery/widgets/progress_step.dart';

class TrackOrderScreen extends StatelessWidget {
  const TrackOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const LatLng agentLocation = LatLng(12.9538, 77.3331);

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          'Track Order',
          style: TextStyle(
            color: AppTheme.secondaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Tracking ID Card
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Tracking ID',
                          style: TextStyle(color: Colors.grey),
                        ),
                        SizedBox(height: 4),
                        Text(
                          '#DL123456789',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            fontFamily: 'monospace',
                          ),
                        ),
                      ],
                    ),
                    Chip(
                      label: const Text(
                        'In Transit',
                        style: TextStyle(color: Colors.white),
                      ),
                      backgroundColor: AppTheme.primaryColor,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Order Progress
            SectionCard(
              title: 'Order Progress',
              child: Column(
                children: const [
                  ProgressStep(title: 'Order Confirmed', isCompleted: true),
                  ProgressStep(title: 'Picked Up', isCompleted: true),
                  ProgressStep(title: 'In Transit', isCompleted: true, isCurrent: true),
                  ProgressStep(title: 'Delivered', isCompleted: false, isLast: true),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Live Location Map
            SectionCard(
              title: 'Live Location',
              child: Container(
                height: 350,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade400,
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: const GoogleMap(
                    initialCameraPosition: CameraPosition(
                      target: agentLocation,
                      zoom: 14.0,
                    ),
                    myLocationEnabled: false,
                    zoomControlsEnabled: false,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Contact Agent Button
            ElevatedButton.icon(
              icon: const Icon(Icons.phone, color: Colors.white),
              label: const Text(
                'Contact Agent',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 55),
                backgroundColor: AppTheme.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
