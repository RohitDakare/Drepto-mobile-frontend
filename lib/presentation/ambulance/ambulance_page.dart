import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class AmbulancePage extends StatefulWidget {
  const AmbulancePage({super.key});

  @override
  State<AmbulancePage> createState() => _AmbulancePageState();
}

class _AmbulancePageState extends State<AmbulancePage> {
  String _step = 'input'; // input, searching, tracking
  String _type = 'Road';
  String _vehicleType = 'basic';
  final TextEditingController _pickupController = TextEditingController();
  final TextEditingController _dropoffController = TextEditingController();

  void _handleBook() {
    setState(() => _step = 'searching');
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) setState(() => _step = 'tracking');
    });
  }

  void _handleCancel() {
    setState(() {
      _step = 'input';
      _pickupController.clear();
      _dropoffController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(12)),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16, top: 8, bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                      color: Colors.red.withValues(alpha: 0.4), blurRadius: 10)
                ]),
            child: Row(
              children: [
                Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                        color: Colors.white, shape: BoxShape.circle)),
                const SizedBox(width: 8),
                const Text('SOS EMERGENCY',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          // Map Background Placeholder
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              image: const DecorationImage(
                image: NetworkImage(
                    'https://maps.googleapis.com/maps/api/staticmap?center=40.714728,-73.998672&zoom=12&size=400x400&key=YOUR_API_KEY'), // Placeholder
                fit: BoxFit.cover,
                opacity: 0.6,
              ),
            ),
            child: _step != 'input'
                ? Center(
                    child: Icon(Icons.location_on, size: 48, color: Colors.red),
                  )
                : null,
          ),

          // Bottom Sheet Content
          Align(
            alignment: Alignment.bottomCenter,
            child: _buildBottomSheet(),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSheet() {
    if (_step == 'input') return _buildInputSheet();
    if (_step == 'searching') return _buildSearchingSheet();
    return _buildTrackingSheet();
  }

  Widget _buildInputSheet() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
              color: Colors.black12, blurRadius: 20, offset: Offset(0, -5))
        ],
      ),
      padding: EdgeInsets.all(6.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
              child: Container(
                  width: 40,
                  height: 4,
                  color: Colors.grey[300],
                  margin: EdgeInsets.only(bottom: 3.h))),

          // Type Selector
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(16)),
            child: Row(
              children: [
                Expanded(child: _buildTypeButton('Road', Colors.red)),
                Expanded(child: _buildTypeButton('Air', Colors.blue)),
              ],
            ),
          ),
          SizedBox(height: 3.h),

          // Inputs
          TextField(
            controller: _pickupController,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.my_location, color: Colors.blue),
              hintText: 'Pickup Location',
              filled: true,
              fillColor: Colors.grey[50],
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none),
            ),
          ),
          SizedBox(height: 1.5.h),
          TextField(
            controller: _dropoffController,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.location_on, color: Colors.red),
              hintText: 'Drop-off (Optional)',
              filled: true,
              fillColor: Colors.grey[50],
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none),
            ),
          ),
          SizedBox(height: 3.h),

          // Vehicle Type
          const Text('VEHICLE TYPE',
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey)),
          SizedBox(height: 1.5.h),
          Row(
            children: [
              _buildVehicleOption('basic', 'Basic', '₹50', Colors.red),
              SizedBox(width: 2.w),
              _buildVehicleOption('oxygen', 'Oxygen', '₹80', Colors.red),
              SizedBox(width: 2.w),
              _buildVehicleOption('icu', 'ICU', '₹150', Colors.red),
            ],
          ),
          SizedBox(height: 3.h),

          SizedBox(
            width: double.infinity,
            height: 6.h,
            child: ElevatedButton(
              onPressed: _handleBook,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
              ),
              child: const Text('Request Now',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchingSheet() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
      padding: EdgeInsets.all(8.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(color: Colors.red),
          SizedBox(height: 4.h),
          const Text('Connecting...',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const Text('Locating nearest emergency unit.',
              style: TextStyle(color: Colors.grey)),
          SizedBox(height: 4.h),
        ],
      ),
    );
  }

  Widget _buildTrackingSheet() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
      padding: EdgeInsets.all(6.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('ARRIVAL IN',
                        style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey,
                            fontWeight: FontWeight.bold)),
                    Text('12 min',
                        style: TextStyle(
                            fontSize: 28, fontWeight: FontWeight.bold)),
                  ]),
              Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                      color: Colors.green[100],
                      borderRadius: BorderRadius.circular(20)),
                  child: const Text('EN ROUTE',
                      style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                          fontSize: 12))),
            ],
          ),
          SizedBox(height: 3.h),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const CircleAvatar(
                radius: 24,
                backgroundColor: Colors.grey,
                child: Icon(Icons.person, color: Colors.white)),
            title: const Text('Driver Assigned',
                style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('Emergency Response Team'),
            trailing: CircleAvatar(
                backgroundColor: Colors.green,
                child: IconButton(
                    icon: const Icon(Icons.call, color: Colors.white),
                    onPressed: () {})),
          ),
          SizedBox(height: 3.h),
          Row(
            children: [
              Expanded(
                  child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12))),
                      child: const Text('Call Driver',
                          style: TextStyle(color: Colors.white)))),
              const SizedBox(width: 16),
              Expanded(
                  child: ElevatedButton(
                      onPressed: _handleCancel,
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[200],
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12))),
                      child: const Text('Cancel',
                          style: TextStyle(color: Colors.black)))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTypeButton(String type, Color color) {
    final isSelected = _type == type;
    return GestureDetector(
      onTap: () => setState(() => _type = type),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          boxShadow: isSelected
              ? [const BoxShadow(color: Colors.black12, blurRadius: 4)]
              : null,
        ),
        alignment: Alignment.center,
        child: Text(type == 'Road' ? 'Road Ambulance' : 'Air Lift',
            style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected ? color : Colors.grey)),
      ),
    );
  }

  Widget _buildVehicleOption(
      String id, String label, String price, Color color) {
    final isSelected = _vehicleType == id;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _vehicleType = id),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color:
                isSelected ? color.withValues(alpha: 0.1) : Colors.transparent,
            border: Border.all(color: isSelected ? color : Colors.grey[200]!),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Text(label,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 13)),
              const SizedBox(height: 4),
              Text(price,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }
}
