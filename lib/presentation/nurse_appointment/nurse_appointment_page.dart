import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../widgets/custom_app_bar.dart';

class NurseAppointmentPage extends StatefulWidget {
  const NurseAppointmentPage({super.key});

  @override
  State<NurseAppointmentPage> createState() => _NurseAppointmentPageState();
}

class _NurseAppointmentPageState extends State<NurseAppointmentPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Selection
  String _categoryFilter = 'All';
  int? _selectedServiceId;

  // Form
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  String _preferredGender = 'Any';

  // State
  bool _isSuccess = false;

  // Mock Data
  final List<String> _categories = [
    'All',
    'Home Care',
    'Specialty',
    'Follow-up'
  ];
  final List<Map<String, dynamic>> _services = [
    {
      'id': 1,
      'title': 'Elderly Care',
      'category': 'Home Care',
      'price': '₹500',
      'duration': '1 hr',
      'icon': 'elderly'
    },
    {
      'id': 2,
      'title': 'Injection Admin',
      'category': 'Home Care',
      'price': '₹200',
      'duration': '15 mins',
      'icon': 'vaccines'
    },
    {
      'id': 3,
      'title': 'Wound Dressing',
      'category': 'Specialty',
      'price': '₹300',
      'duration': '30 mins',
      'icon': 'healing'
    },
    {
      'id': 4,
      'title': 'Post-Op Check',
      'category': 'Follow-up',
      'price': '₹400',
      'duration': '45 mins',
      'icon': 'medical_services'
    },
  ];

  final List<Map<String, dynamic>> _appointments = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _dateController.dispose();
    _timeController.dispose();
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _handleBookSubmit() {
    setState(() {
      _isSuccess = true;
      final service =
          _services.firstWhere((s) => s['id'] == _selectedServiceId);
      _appointments.add({
        'id': DateTime.now().millisecondsSinceEpoch,
        'service': service['title'],
        'date': _dateController.text,
        'time': _timeController.text,
        'status': 'Scheduled',
      });
    });
  }

  void _resetFlow() {
    setState(() {
      _isSuccess = false;
      _selectedServiceId = null;
      _dateController.clear();
      _timeController.clear();
      _addressController.clear();
      _notesController.clear();
      _tabController.animateTo(1); // Go to Track tab
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isSuccess) return _buildSuccessView(Theme.of(context));

    return Scaffold(
      appBar: CustomAppBar(title: 'Nurse Services'),
      body: Column(
        children: [
          Container(
            color: Theme.of(context).colorScheme.surface,
            child: TabBar(
              controller: _tabController,
              tabs: const [
                Tab(text: 'Book a Nurse'),
                Tab(text: 'My Appointments'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildBookTab(Theme.of(context)),
                _buildTrackTab(Theme.of(context)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookTab(ThemeData theme) {
    final filteredServices = _categoryFilter == 'All'
        ? _services
        : _services.where((s) => s['category'] == _categoryFilter).toList();

    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Categories
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _categories
                  .map((cat) => Padding(
                        padding: EdgeInsets.only(right: 2.w),
                        child: FilterChip(
                          label: Text(cat),
                          selected: _categoryFilter == cat,
                          onSelected: (val) =>
                              setState(() => _categoryFilter = cat),
                          backgroundColor: theme.colorScheme.surface,
                          selectedColor: theme.colorScheme.secondaryContainer,
                        ),
                      ))
                  .toList(),
            ),
          ),
          SizedBox(height: 3.h),

          // Services Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.1,
              crossAxisSpacing: 3.w,
              mainAxisSpacing: 3.w,
            ),
            itemCount: filteredServices.length,
            itemBuilder: (context, index) {
              final service = filteredServices[index];
              final isSelected = _selectedServiceId == service['id'];
              return GestureDetector(
                onTap: () => setState(() => _selectedServiceId = service['id']),
                child: Container(
                  padding: EdgeInsets.all(3.w),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? theme.colorScheme.secondaryContainer
                        : theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected
                          ? theme.colorScheme.secondary
                          : theme.colorScheme.outline.withValues(alpha: 0.2),
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.medical_services_outlined,
                          size: 30,
                          color: isSelected
                              ? theme.colorScheme.onSecondaryContainer
                              : theme.colorScheme.secondary),
                      SizedBox(height: 1.h),
                      Text(service['title'],
                          style: theme.textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center),
                      Text(service['price'],
                          style: theme.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: theme.colorScheme.secondary)),
                    ],
                  ),
                ),
              );
            },
          ),

          SizedBox(height: 4.h),
          Text('Booking Details',
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold)),
          SizedBox(height: 2.h),

          // Form
          Row(
            children: [
              Expanded(
                  child: TextField(
                      controller: _dateController,
                      decoration: InputDecoration(
                          labelText: 'Date',
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12)),
                          suffixIcon: Icon(Icons.calendar_today)))),
              SizedBox(width: 3.w),
              Expanded(
                  child: TextField(
                      controller: _timeController,
                      decoration: InputDecoration(
                          labelText: 'Time',
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12)),
                          suffixIcon: Icon(Icons.access_time)))),
            ],
          ),
          SizedBox(height: 2.h),
          TextField(
              controller: _addressController,
              decoration: InputDecoration(
                  labelText: 'Address',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)))),
          SizedBox(height: 2.h),

          Text('Gender Preference', style: theme.textTheme.bodyMedium),
          Row(
              children: ['Any', 'Female', 'Male']
                  .map((g) => Expanded(
                        child: RadioListTile<String>(
                          title: Text(g, style: TextStyle(fontSize: 12)),
                          value: g,
                          groupValue: _preferredGender,
                          contentPadding: EdgeInsets.zero,
                          onChanged: (val) =>
                              setState(() => _preferredGender = val!),
                        ),
                      ))
                  .toList()),

          SizedBox(height: 4.h),
          SizedBox(
            width: double.infinity,
            height: 6.h,
            child: ElevatedButton(
              onPressed: (_selectedServiceId != null &&
                      _dateController.text.isNotEmpty)
                  ? _handleBookSubmit
                  : null,
              style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.secondary,
                  foregroundColor: theme.colorScheme.onSecondary),
              child: const Text('Confirm Request'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrackTab(ThemeData theme) {
    if (_appointments.isEmpty) {
      return Center(child: Text('No appointments yet.'));
    }
    return ListView.builder(
      padding: EdgeInsets.all(4.w),
      itemCount: _appointments.length,
      itemBuilder: (context, index) {
        final appt = _appointments[index];
        return Card(
          margin: EdgeInsets.only(bottom: 2.h),
          child: ListTile(
            leading: CircleAvatar(child: Icon(Icons.medical_services)),
            title: Text(appt['service']),
            subtitle: Text('${appt['date']} at ${appt['time']}'),
            trailing: Chip(label: Text(appt['status'])),
          ),
        );
      },
    );
  }

  Widget _buildSuccessView(ThemeData theme) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle, size: 80, color: Colors.green),
            SizedBox(height: 2.h),
            Text('Booking Confirmed!', style: theme.textTheme.headlineSmall),
            SizedBox(height: 4.h),
            ElevatedButton(onPressed: _resetFlow, child: Text('Track Status')),
          ],
        ),
      ),
    );
  }
}
