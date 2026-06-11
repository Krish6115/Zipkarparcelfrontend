import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:user_side/core/theme/app_theme.dart';
// import 'package:user_side/core/widgets/section_card.dart';
import 'package:user_side/features/shell/app_shell.dart';
import 'package:intl/intl.dart'; // For date formatting

class SendParcelScreen extends StatefulWidget {
  const SendParcelScreen({super.key});

  @override
  State<SendParcelScreen> createState() => _SendParcelScreenState();
}

class _SendParcelScreenState extends State<SendParcelScreen> {
  final _senderLocationController = TextEditingController();
  final _recipientLocationController = TextEditingController();
  final _parcelWeightController = TextEditingController();
  String? _parcelType;

  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  GoogleMapController? _mapController;
  static const LatLng _center = LatLng(12.9716, 77.5946);
  static const CameraPosition _initialCamera = CameraPosition(
    target: _center,
    zoom: 11.0,
  );

  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: ColorScheme.light(
              primary: AppTheme.primaryColor,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: AppTheme.primaryColor),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            timePickerTheme: TimePickerThemeData(
              dialHandColor: AppTheme.primaryColor,
              hourMinuteTextColor: AppTheme.primaryColor,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  @override
  void dispose() {
    _senderLocationController.dispose();
    _recipientLocationController.dispose();
    _parcelWeightController.dispose();
    _mapController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mapGestureRecognizers = <Factory<OneSequenceGestureRecognizer>>{
      Factory<OneSequenceGestureRecognizer>(() => EagerGestureRecognizer()),
    };

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(
          'Send Parcel',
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
            // Sender & Recipient Card
            _modernSectionCard(
              title: 'Sender & Recipient',
              child: Column(
                children: [
                  _modernTextField(
                    controller: _senderLocationController,
                    hint: "Sender's Location",
                    icon: Icons.location_on_outlined,
                    iconColor: Colors.red,
                  ),
                  const SizedBox(height: 16),
                  _modernTextField(
                    controller: _recipientLocationController,
                    hint: "Recipient's Location",
                    icon: Icons.location_on,
                    iconColor: AppTheme.primaryColor,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Parcel Details Card
            _modernSectionCard(
              title: 'Parcel Details',
              child: Column(
                children: [
                  _modernTextField(
                    controller: _parcelWeightController,
                    hint: 'Parcel Weight (kg)',
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),
                  _modernDropdown(),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Schedule Pickup Card
            _modernSectionCard(
              title: 'Schedule Pickup',
              child: Column(
                children: [
                  _modernListTile(
                    icon: Icons.calendar_today,
                    text: _selectedDate == null
                        ? 'Select Date'
                        : DateFormat.yMMMd().format(_selectedDate!),
                    onTap: () => _selectDate(context),
                  ),
                  _modernListTile(
                    icon: Icons.access_time,
                    text: _selectedTime == null
                        ? 'Select Time'
                        : _selectedTime!.format(context),
                    onTap: () => _selectTime(context),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Map
            _modernMap(mapGestureRecognizers),
            const SizedBox(height: 16),
            // Order Summary Card
            _modernSectionCard(
              title: 'Order Summary',
              child: Column(
                children: [
                  _buildSummaryRow('Distance', '12 km'),
                  _buildSummaryRow('Estimated Time', '45 mins'),
                  const Divider(height: 24),
                  _buildSummaryRow('Delivery Fee', '₹80.00', isTotal: true),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Confirm Button
            ElevatedButton(
              onPressed: () {
                final appShellState =
                    context.findAncestorStateOfType<AppShellState>();
                appShellState?.onTabTapped(1);
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 55),
                backgroundColor: AppTheme.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
              ),
              child: const Text(
                'Confirm & Pay',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _modernTextField({
    required TextEditingController controller,
    required String hint,
    IconData? icon,
    Color? iconColor,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: icon != null ? Icon(icon, color: iconColor) : null,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _modernDropdown() {
    return DropdownButtonFormField<String>(
      value: _parcelType,
      hint: const Text('Parcel Type'),
      onChanged: (value) => setState(() => _parcelType = value),
      items: ['Document', 'Box', 'Fragile']
          .map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _modernListTile({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: Icon(icon, color: AppTheme.primaryColor),
        title: Text(
          text,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        trailing: const Icon(Icons.keyboard_arrow_right),
        onTap: onTap,
      ),
    );
  }

  Widget _modernMap(Set<Factory<OneSequenceGestureRecognizer>> mapGestureRecognizers) {
    return Container(
      height: 250,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.grey.shade400, blurRadius: 6, offset: const Offset(0, 3))],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: GoogleMap(
          onMapCreated: _onMapCreated,
          initialCameraPosition: _initialCamera,
          myLocationButtonEnabled: false,
          zoomControlsEnabled: false,
          gestureRecognizers: mapGestureRecognizers,
        ),
      ),
    );
  }

  Widget _modernSectionCard({required String title, required Widget child}) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      margin: EdgeInsets.zero,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String title, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
                fontSize: isTotal ? 16 : 14,
                fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
                color: Colors.grey.shade600),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 18 : 16,
              fontWeight: FontWeight.bold,
              color: AppTheme.secondaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
