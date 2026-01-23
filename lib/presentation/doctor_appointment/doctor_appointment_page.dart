import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_image_widget.dart';

class DoctorAppointmentPage extends StatefulWidget {
  const DoctorAppointmentPage({super.key});

  @override
  State<DoctorAppointmentPage> createState() => _DoctorAppointmentPageState();
}

class _DoctorAppointmentPageState extends State<DoctorAppointmentPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();

  // Filters
  String _availabilityFilter = 'All';
  String _ratingFilter = 'All';
  bool _showFilters = false;

  // Selection
  Map<String, dynamic>? _selectedDoctor;
  DateTime? _selectedDate;
  String? _selectedTime;
  final TextEditingController _addressController = TextEditingController();

  // View State
  bool _isBooking = false;
  bool _isSuccess = false;

  // Mock Data
  final List<Map<String, dynamic>> _doctors = List.generate(
    6,
    (index) => {
      'id': index,
      'name': 'Dr. Name ${index + 1}',
      'specialty': [
        'Cardiologist',
        'Dermatologist',
        'General Physician'
      ][index % 3],
      'rating': 4.5 + (index * 0.1),
      'reviews': 100 + index * 20,
      'image':
          'https://img.rocket.new/generatedImages/rocket_gen_img_126a6b0dc-1763300720152.png',
      'available': ['Today', 'Tomorrow'][index % 2],
    },
  );

  final List<Map<String, dynamic>> _appointments = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _handleBookClick(Map<String, dynamic> doctor) {
    setState(() {
      _selectedDoctor = doctor;
      _isBooking = true;
      _selectedDate = null;
      _selectedTime = null;
      _addressController.clear();
      _isSuccess = false;
    });
  }

  void _confirmBooking() {
    setState(() {
      _isSuccess = true;
      _appointments.add({
        'id': DateTime.now().millisecondsSinceEpoch,
        'doctorName': _selectedDoctor!['name'],
        'specialty': _selectedDoctor!['specialty'],
        'date':
            "${_selectedDate?.year}-${_selectedDate?.month}-${_selectedDate?.day}",
        'time': _selectedTime,
        'status': 'Upcoming',
        'image': _selectedDoctor!['image'],
      });
    });
  }

  void _resetFlow() {
    setState(() {
      _isBooking = false;
      _isSuccess = false;
      _selectedDoctor = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_isSuccess) return _buildSuccessView(theme);
    if (_isBooking) return _buildBookingView(theme);

    return Scaffold(
      appBar: CustomAppBar(title: 'Doctor Appointments'),
      body: Column(
        children: [
          Container(
            color: theme.colorScheme.surface,
            child: TabBar(
              controller: _tabController,
              tabs: const [
                Tab(text: 'Find a Doctor'),
                Tab(text: 'My Appointments'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildFindDoctorTab(theme),
                _buildAppointmentsTab(theme),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFindDoctorTab(ThemeData theme) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        children: [
          // Search & Filter
          Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                ),
              ],
            ),
            padding: EdgeInsets.all(2.w),
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search doctors, specialties...',
                    prefixIcon: Icon(Icons.search,
                        color: theme.colorScheme.onSurfaceVariant),
                    border: InputBorder.none,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.filter_list,
                          color: theme.colorScheme.primary),
                      onPressed: () =>
                          setState(() => _showFilters = !_showFilters),
                    ),
                  ),
                ),
                if (_showFilters) ...[
                  Divider(height: 1),
                  Padding(
                    padding: EdgeInsets.all(2.w),
                    child: Row(
                      children: [
                        Expanded(
                            child: _buildDropdown(
                          value: _availabilityFilter,
                          items: ['All', 'Today', 'Tomorrow'],
                          onChanged: (v) =>
                              setState(() => _availabilityFilter = v!),
                          label: 'Availability',
                        )),
                        SizedBox(width: 2.w),
                        Expanded(
                            child: _buildDropdown(
                          value: _ratingFilter,
                          items: ['All', '4.5+', '4.8+'],
                          onChanged: (v) => setState(() => _ratingFilter = v!),
                          label: 'Rating',
                        )),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(height: 3.h),

          // Doctor List
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _doctors.length,
            separatorBuilder: (context, index) => SizedBox(height: 2.h),
            itemBuilder: (context, index) {
              final doc = _doctors[index];
              return Container(
                padding: EdgeInsets.all(4.w),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                      color: theme.colorScheme.outline.withValues(alpha: 0.1)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: CustomImageWidget(
                            imageUrl: doc['image'],
                            width: 20.w,
                            height: 20.w,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      doc['name'],
                                      style: theme.textTheme.titleMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 2.w, vertical: 0.5.h),
                                    decoration: BoxDecoration(
                                      color:
                                          Colors.amber.withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(Icons.star,
                                            size: 14, color: Colors.amber),
                                        SizedBox(width: 1.w),
                                        Text('${doc['rating']}',
                                            style: theme.textTheme.labelSmall
                                                ?.copyWith(
                                                    color: Colors.amber[800],
                                                    fontWeight:
                                                        FontWeight.bold)),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 0.5.h),
                              Text(doc['specialty'],
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                      color: theme.colorScheme.primary)),
                              SizedBox(height: 1.h),
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 2.w, vertical: 0.5.h),
                                decoration: BoxDecoration(
                                  color:
                                      theme.colorScheme.surfaceContainerHighest,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                    'Next Available: ${doc['available']}',
                                    style: theme.textTheme.labelSmall),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 2.h),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => _handleBookClick(doc),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: theme.colorScheme.surface,
                          foregroundColor: theme.colorScheme.onSurface,
                          side: BorderSide(
                              color: theme.colorScheme.outline
                                  .withValues(alpha: 0.3)),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('Book Visit'),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAppointmentsTab(ThemeData theme) {
    if (_appointments.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.calendar_today_outlined,
                size: 64, color: theme.colorScheme.outline),
            SizedBox(height: 2.h),
            Text('No Upcoming Appointments',
                style: theme.textTheme.titleMedium),
            SizedBox(height: 1.h),
            ElevatedButton(
              onPressed: () => _tabController.animateTo(0),
              child: const Text('Find a Doctor'),
            ),
          ],
        ),
      );
    }
    return ListView.builder(
      padding: EdgeInsets.all(4.w),
      itemCount: _appointments.length,
      itemBuilder: (context, index) {
        final appt = _appointments[index];
        return Card(
          margin: EdgeInsets.only(bottom: 2.h),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: EdgeInsets.all(4.w),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: NetworkImage(appt['image']),
                ),
                SizedBox(width: 4.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(appt['doctorName'],
                          style: theme.textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold)),
                      Text(appt['specialty'],
                          style: theme.textTheme.bodyMedium
                              ?.copyWith(color: theme.colorScheme.primary)),
                      SizedBox(height: 0.5.h),
                      Row(
                        children: [
                          Icon(Icons.calendar_month,
                              size: 14,
                              color: theme.colorScheme.onSurfaceVariant),
                          SizedBox(width: 1.w),
                          Text(appt['date'], style: theme.textTheme.bodySmall),
                          SizedBox(width: 3.w),
                          Icon(Icons.access_time,
                              size: 14,
                              color: theme.colorScheme.onSurfaceVariant),
                          SizedBox(width: 1.w),
                          Text(appt['time'], style: theme.textTheme.bodySmall),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBookingView(ThemeData theme) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            icon: const Icon(Icons.arrow_back), onPressed: _resetFlow),
        title: const Text('Book Appointment'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Selected Doctor Header
            Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color:
                    theme.colorScheme.primaryContainer.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                      radius: 24,
                      backgroundImage: NetworkImage(_selectedDoctor!['image'])),
                  SizedBox(width: 3.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Dr. ${_selectedDoctor!['name']}',
                          style: theme.textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold)),
                      Text(_selectedDoctor!['specialty'],
                          style: theme.textTheme.bodyMedium),
                    ],
                  )
                ],
              ),
            ),
            SizedBox(height: 4.h),

            Text('Select Date',
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
            SizedBox(height: 2.h),
            CalendarDatePicker(
              initialDate: DateTime.now(),
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(const Duration(days: 30)),
              onDateChanged: (val) => setState(() => _selectedDate = val),
            ),

            SizedBox(height: 2.h),
            Text('Select Time',
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
            SizedBox(height: 2.h),
            Wrap(
              spacing: 2.w,
              runSpacing: 2.w,
              children: [
                "09:00 AM",
                "10:00 AM",
                "11:00 AM",
                "02:00 PM",
                "04:00 PM"
              ].map((time) {
                final isSelected = _selectedTime == time;
                return ChoiceChip(
                  label: Text(time),
                  selected: isSelected,
                  onSelected: (selected) =>
                      setState(() => _selectedTime = selected ? time : null),
                  selectedColor: theme.colorScheme.primary,
                  labelStyle: TextStyle(
                      color: isSelected
                          ? theme.colorScheme.onPrimary
                          : theme.colorScheme.onSurface),
                );
              }).toList(),
            ),

            SizedBox(height: 4.h),
            TextField(
              controller: _addressController,
              decoration: InputDecoration(
                labelText: 'Patient Address',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              maxLines: 3,
            ),

            SizedBox(height: 4.h),
            SizedBox(
              width: double.infinity,
              height: 6.h,
              child: ElevatedButton(
                onPressed: (_selectedDate != null &&
                        _selectedTime != null &&
                        _addressController.text.isNotEmpty)
                    ? _confirmBooking
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: theme.colorScheme.onPrimary,
                ),
                child: const Text('Confirm Booking'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessView(ThemeData theme) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(6.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(6.w),
                decoration: BoxDecoration(
                    color: Colors.green[50], shape: BoxShape.circle),
                child: Icon(Icons.check, size: 48, color: Colors.green),
              ),
              SizedBox(height: 4.h),
              Text('Booking Confirmed!',
                  style: theme.textTheme.headlineMedium
                      ?.copyWith(fontWeight: FontWeight.bold)),
              SizedBox(height: 2.h),
              Text('Your appointment has been successfully scheduled.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyLarge
                      ?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
              SizedBox(height: 6.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _resetFlow,
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 2.h),
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: theme.colorScheme.onPrimary,
                  ),
                  child: const Text('Back to Dashboard'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown(
      {required String value,
      required List<String> items,
      required Function(String?) onChanged,
      required String label}) {
    return DropdownButtonFormField<String>(
      value: value,
      items:
          items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        contentPadding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
